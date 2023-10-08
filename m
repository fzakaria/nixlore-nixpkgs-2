From: "dmytrokyrychuk" <dmytrokyrychuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-autorandr: init at 0.0.2
Date: Sun, 08 Oct 2023 20:24:03 +0000
Message-ID: <259784.rc1349771872@nixpkgs.nixlore.dev>
In-Reply-To: <259784.rc1349761786@nixpkgs.nixlore.dev>
References: <259784@nixpkgs.nixlore.dev> <259784.rc1349761786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259784#discussion_r1349771872
X-GitHub-Login: dmytrokyrychuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spice-autorandr/default.nix b/pkgs/applications/misc/spice-autorandr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ autoconf automake libX11 libXrandr ];
> +  buildPhase = ''
> +    autoreconf -is
> +    ./configure
> +    make
> +  '';

After further testing I realized that I was still testing the previous version of the package with `buildPhase` still included. After removing `buildPhase` the build eventually failed during `installPhase` like so:

```
❯ nix-build -A spice-autorandr
this derivation will be built:
  /nix/store/jhkrw793y0i52h037yip6b0lj5b2kqwr-spice-autorandr.drv
building '/nix/store/jhkrw793y0i52h037yip6b0lj5b2kqwr-spice-autorandr.drv'...
unpacking sources
unpacking source archive /nix/store/06dq89f8lip7z46ibq2dx861iipjk5bb-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
no Makefile or custom buildPhase, doing nothing
installing
cp: cannot stat 'spice-autorandr': No such file or directory
```

I corrected this by adding

```
  preConfigure = ''
    autoreconf -is
  '';
```
