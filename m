From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sat, 24 Dec 2022 01:27:40 +0000
Message-ID: <146583.rc1056711109@nixpkgs.nixlore.dev>
In-Reply-To: <146583.patch.f80b12804b55@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev> <146583.patch.f80b12804b55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#discussion_r1056711109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -253,6 +264,15 @@ self = stdenv.mkDerivation {
>          '';
>          disallowedRequisites = [ llvmPackages.llvm self.drivers ];
>        };
> +    } // lib.optionalAttrs (stdenv.isLinux && stdenv.isx86_64) {
> +      doesNotRelyOnTargetPlatform = stdenv.mkDerivation {
> +        name = "mesa-does-not-rely-on-target-platform";
> +        # Is there any better way to reference cross-compiled `self`?
> +        ok = pkgs.pkgsCross.aarch64-multiplatform.buildPackages.mesa == pkgs.mesa;

```suggestion
        ok = pkgsCross.aarch64-multiplatform.buildPackages.mesa == mesa;
```
