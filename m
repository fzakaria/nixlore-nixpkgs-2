From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geopandas: fix tests
Date: Sat, 23 Apr 2022 18:12:49 +0000
Message-ID: <169977.rc856954587@nixpkgs.nixlore.dev>
In-Reply-To: <169977.patch.68379ff97637@nixpkgs.nixlore.dev>
References: <169977@nixpkgs.nixlore.dev> <169977.patch.68379ff97637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169977#discussion_r856954587
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
> @@ -14,6 +14,19 @@ buildPythonPackage rec {
>      sha256 = "14azl3gppqn90k8h4hpjilsivj92k6p1jh7mdr6p4grbww1b7sdq";
>    };
>  
> +  patches = [
> +    # Fixes a test, will be included in the next release after 0.10.2
> +    (fetchpatch {
> +      url = "https://github.com/geopandas/geopandas/pull/2219/commits/ac67515c9df745b672cca1669adf05eaf5cb0f3b.patch";

generally we prefer not to use pull requests, as they aren't guarenteed to be stable. But these have been merged, so unlikely to be changed. And eventually should be removed
