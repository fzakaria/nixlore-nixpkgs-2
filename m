From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix static build
Date: Sun, 18 Oct 2020 15:39:44 +0000
Message-ID: <100906.rc507177930@nixpkgs.nixlore.dev>
In-Reply-To: <100906.patch.4879ea90342e@nixpkgs.nixlore.dev>
References: <100906@nixpkgs.nixlore.dev> <100906.patch.4879ea90342e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100906#discussion_r507177930
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -72,6 +72,18 @@ stdenv.mkDerivation rec {
> [...]
> +  # During static build, configure flag fails to recognize "libedit",
> +  # since it uses "pkg-config" which reports "-ledit" LDFLAGS, while
> +  # "-ledit -lncurses" actually needed (this is what used if pkg-config
> +  # is not available). Not sure why it works during dynamic build.
> +  #
> +  #     ~kaction
> +  + optionalString stdenv.hostPlatform.isStatic ''
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -lncurses"

Fixing static builds is great, but this doesn't seem like the right way to do it.

* `NIX_LDFLAGS` is a hack that should only be used as last resort. It sneaks flags past the package's build system, thus often making downstream packages not work as expected.
* `pkg-config` _should_ be able to figure that out, if used:
  ```sh
  % nix-shell -A openssh

  $ pkg-config --libs libedit
  -L/nix/store/sbfj9lhpfi5v9vwrdf9my8l1m7cwbi37-libedit-20191231-3.1/lib -ledit

  $ pkg-config --libs libedit --static
  -L/nix/store/sbfj9lhpfi5v9vwrdf9my8l1m7cwbi37-libedit-20191231-3.1/lib -ledit -lncurses
  ```

Notice how when `--static` is passed to `pkg-config`, it actually emits the required flags of the recursive dependencies.

The way that works is this:

```sh
$ echo $PKG_CONFIG_PATH | tr ':' '\n' | grep libedit | head -n1
/nix/store/wx8xws36cz66gabl9sapgaz9p70h7x1m-libedit-20191231-3.1-dev/lib/pkgconfig

$ cat /nix/store/wx8xws36cz66gabl9sapgaz9p70h7x1m-libedit-20191231-3.1-dev/lib/pkgconfig/libedit.pc
...
Libs: -L${libdir} -ledit
Libs.private: -lncurses 
...
```

Here we can see that the `.pc` file for `libedit` "remembers" its non-dynamic dependencies in `Libs.private`, so that when asked to be linked in statically by a downstream package, it can emit them.

This is `pkg-config`'s direct way to address your observation:

> It seems that this is symptom of more general problem: if library "foo"
> depends on library "bar", then to link dynamically program that uses
> library "foo" it is enough to pass "-lfoo" to compiler, but it is
> necessary to pass "-lfoo -lbar" (in that order) to compiler to link it
> statically.

So, the right way that this _should_ work is that you tell `openssh`'s build system to link itself statically, based on that it should invoke `pkg-config` with the `--static` flag, and then this manual addition of flags should not be necessary.

Clearly somewhere that process breaks down, and the best way forward is to investigate where.
