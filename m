From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: stdenv: enable parallel builds by default in make-derivation.nix
Date: Wed, 27 Oct 2021 17:04:12 +0000
Message-ID: <142904.rc737675559@nixpkgs.nixlore.dev>
In-Reply-To: <142904.rc737427283@nixpkgs.nixlore.dev>
References: <142904@nixpkgs.nixlore.dev> <142904.rc737427283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142904#discussion_r737675559
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -310,7 +312,8 @@ else let
>            llvm-config = 'llvm-config-native'
>          '';
>        in [ "--cross-file=${crossFile}" ] ++ mesonFlags;
> -    } // lib.optionalAttrs (attrs.enableParallelBuilding or false) {
> +    } // lib.optionalAttrs enableParallelBuilding {

If I understand your suggestion that would be:
```
...
 } // lib.optionalAttrs (attrs.enableParallelBuilding or true) {
    enableParallelBuilding = attrs.enableParallelChecking or true;
 ...
 ```
 
Is it better that current example? It looks more roundabout to me than using direct variable.
