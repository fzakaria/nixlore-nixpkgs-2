From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 08:07:05 +0000
Message-ID: <249464.rc1329735245@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1313412750@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1313412750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329735245
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -106,13 +111,40 @@ let
> [...]
> +  thirdPartyPackagePath = "package.zip";
> +  thirdPartyPackagesDrvs = map (pkg: pkg.override { inherit thirdPartyPackagePath python3; }) thirdPartyPackages;
> +
> +  thirdPartyPackagesJoined =
> +    runCommand "thirdPartyPackagesJoined"
> +      {
> +        inherit thirdPartyPackagesDrvs;
> +        nativeBuildInputs = [unzip jq];

Done!
