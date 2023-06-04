From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optionalAttrs instead of 'then {}'
Date: Sun, 04 Jun 2023 19:54:19 +0000
Message-ID: <235924.rc1217060654@nixpkgs.nixlore.dev>
In-Reply-To: <235924.patch.ed3b102d1e51@nixpkgs.nixlore.dev>
References: <235924@nixpkgs.nixlore.dev> <235924.patch.ed3b102d1e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235924#discussion_r1217060654
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules-obsolete/quicklisp-to-nix-overrides.nix b/pkgs/development/lisp-modules-obsolete/quicklisp-to-nix-overrides.nix
> @@ -4,8 +4,7 @@ let
>    skipBuildPhase = x: {
>      overrides = y: ((x.overrides y) // { buildPhase = "true"; });
>    };
> -  multiOverride = l: x: if l == [] then {} else
> -    ((builtins.head l) x) // (multiOverride (builtins.tail l) x);
> +  multiOverride = l: x: lib.optionalAttrs (l != []) ((builtins.head l) x) // (multiOverride (builtins.tail l) x);

`lib` isn't in scope here.
```suggestion
  multiOverride = l: x: pkgs.lib.optionalAttrs (l != []) ((builtins.head l) x) // (multiOverride (builtins.tail l) x);
```
