From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: fix Darwin build
Date: Fri, 03 Feb 2023 13:45:28 +0000
Message-ID: <214344.rc1095816089@nixpkgs.nixlore.dev>
In-Reply-To: <214344.patch.6dd324df0dd0@nixpkgs.nixlore.dev>
References: <214344@nixpkgs.nixlore.dev> <214344.patch.6dd324df0dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214344#discussion_r1095816089
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -67,7 +66,13 @@ buildNpmPackage rec {
>  
>    npmDepsHash = "sha256-Ncf07ggyOnz/2SpgdmaYS2X/8Bad+J2sz8Yyx9Iri3E=";
>  
> -  nativeBuildInputs = [ nodejs remarshal ttfautohint-nox ];

As the removal of `nodejs` isn't required for fixing Darwin, wonder if it's worth splitting into its own commit...? (cc @wegank, what do you think?)
