From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 08:03:18 +0000
Message-ID: <249464.rc1329731018@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305961066@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305961066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329731018
X-GitHub-Login: jfly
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

Marking resolved as we did this.
