From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: generate apple packages preparing for update macos sdk
Date: Wed, 20 Jan 2021 01:38:35 +0000
Message-ID: <108590.rc560615679@nixpkgs.nixlore.dev>
In-Reply-To: <108590.rc559203682@nixpkgs.nixlore.dev>
References: <108590@nixpkgs.nixlore.dev> <108590.rc559203682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108590#discussion_r560615679
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -135,125 +138,135 @@ let
> [...]
> +    pname = builtins.head (stdenv.lib.splitString "/" namePath);
> +    appleDerivation = appleDerivation_ pname version sdkName sha256;
> +    callPackage = pkgs.newScope (packages // pkgs.darwin // { inherit appleDerivation; });
> +  in callPackage (./. + "/${namePath}");
> +
> +  applePackageOnSDK = namePath: sdkName: sha256: let
> +    pname = builtins.head (stdenv.lib.splitString "/" namePath);
> +    version = sdkNames.${sdkName}.${pname} or "";

Okay, it can be `applePackage "IOKit" "" ...`. Then we can get rid of this custom condition?
