From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscx/ms-vsliveshare-vsliveshare: 1.0.2902 -> 1.0.3912
Date: Sat, 06 Mar 2021 18:27:56 +0000
Message-ID: <115277.rc588914309@nixpkgs.nixlore.dev>
In-Reply-To: <115277.patch.e7ac1e7e3cbf@nixpkgs.nixlore.dev>
References: <115277@nixpkgs.nixlore.dev> <115277.patch.e7ac1e7e3cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115277#discussion_r588914309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/ms-vsliveshare-vsliveshare/default.nix b/pkgs/misc/vscode-extensions/ms-vsliveshare-vsliveshare/default.nix
> @@ -37,11 +38,17 @@ in ((vscode-utils.override { stdenv = gccStdenv; }).buildVscodeMarketplaceExtens
> [...]
> -    version = "1.0.2902";
> -    sha256 = "0fx2vi0wxamcwqcgcx7wpg8hi7f1c2pibrmd2qy2whilpsv3gzmb";
> +    version = "1.0.3912";
> +    sha256 = "1k5yy04q85jjr7hzrv0s7x1m2251kglb038wcvvbs568vpscghi8";
>    };
> -}).overrideAttrs(attrs: {
> -  buildInputs = attrs.buildInputs ++ libs ++ [ autoPatchelfHook bash file makeWrapper ];
> +}).overrideAttrs({ nativeBuildInputs ? [], buildInputs ? [], ... }: {

Can't we just define the buildInputs and they get appended?
