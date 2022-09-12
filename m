From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Mon, 12 Sep 2022 13:51:54 +0000
Message-ID: <176819.rc968448943@nixpkgs.nixlore.dev>
In-Reply-To: <176819.rc965424388@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.rc965424388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r968448943
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    ++ lib.optionals (enableXFCE) [ xfce.xfconf ];
> +
> +  buildInputs =
> +    runtimeDependencies
> +    ++ lib.optionals (enableOpenCLModule) [ opencl-headers ]
> +    ++ lib.optionals (enableX11) [ xorg.libX11 ];
> +
> +  LD_LIBRARY_PATH = lib.makeLibraryPath runtimeDependencies;

Only reason not to would be overrides. If its in the `mkDerivation` scope you could do this to add something to the generated wrapper:

```nix
fastpatch.overrideAttrs (prev: {
  libraryPath = prev.libraryPath or [] ++ [ some_lib ];
})
```
While if its local to the phase you'd have to rewrite said phase because you cannot append to or even read the list.

Because of that I'd say it's best to keep stuff like dependencies in the `mkDerivation` scope, and use the `let ... in` blocks for values that have little reason to be overwritten. Stuff like string shorthands you otherwise need to repeat, quick functions you'll use once, etc.
