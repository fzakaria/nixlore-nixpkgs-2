From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 25 Aug 2023 17:41:11 +0000
Message-ID: <249464.rc1305961066@nixpkgs.nixlore.dev>
In-Reply-To: <249464.patch.d0bec347c4b2@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.patch.d0bec347c4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1305961066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -106,13 +111,42 @@ let
> [...]
> +    runCommand "thirdPartyPackagesJoined"
> +      {
> +        inherit thirdPartyPackagesDrvs;
> +      } ''
> +      mkdir $out
> +
> +      for pkg in $thirdPartyPackagesDrvs; do
> +        ${lib.getBin unzip}/bin/unzip $pkg/package.zip -d unpacked

unzip should be added to nativeBuildInputs instead
