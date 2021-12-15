From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.blspy: 1.0.6 -> 1.0.8
Date: Wed, 15 Dec 2021 01:17:27 +0000
Message-ID: <150789.rc769169876@nixpkgs.nixlore.dev>
In-Reply-To: <150789.patch.8ef21f4b411c@nixpkgs.nixlore.dev>
References: <150789@nixpkgs.nixlore.dev> <150789.patch.8ef21f4b411c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150789#discussion_r769169876
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blspy/default.nix b/pkgs/development/python-modules/blspy/default.nix
> @@ -40,12 +40,13 @@ buildPythonPackage rec {
> [...]
> -      url = "https://github.com/Chia-Network/bls-signatures/pull/287/commits/797241e9dae1c164c862cbdb38c865d4b124a601.patch";
> -      sha256 = "sha256-tlc4aA75gUxt5OaSNZqIlO//PXjmddVgVLYuVEFNmkE=";
> +      catch2_src = fetchFromGitHub {
> +        owner = "catchorg";
> +        repo = "Catch2";
> +        rev = "v2.13.7"; # pinned by blspy
> +        sha256 = "NhZ8Hh7dka7KggEKKZyEbIZahuuTYeCT7cYYSUvkPzI=";
> +        fetchSubmodules = true;

`fetchSubmodules` could be removed, maybe
