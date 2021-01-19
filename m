From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: generate apple packages preparing for update macos sdk
Date: Tue, 19 Jan 2021 18:46:32 +0000
Message-ID: <108590.rc560403894@nixpkgs.nixlore.dev>
In-Reply-To: <108590.rc559203682@nixpkgs.nixlore.dev>
References: <108590@nixpkgs.nixlore.dev> <108590.rc559203682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108590#discussion_r560403894
X-GitHub-Login: holymonson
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

We can't because all the `IOKit`s' version are not listed on `versions` prior to this PR. They are fine to use `sdkName ` as `version` previously, but not now if we require a specific version. It's OK to use an empty string, I will get them correct versions when updating IOKit later.
