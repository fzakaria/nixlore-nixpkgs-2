From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.poetry-core: 1.0.0 -> 1.0.2
Date: Mon, 08 Mar 2021 18:09:57 +0000
Message-ID: <114970.rc589638911@nixpkgs.nixlore.dev>
In-Reply-To: <114970.patch.b1d4fe6b8443@nixpkgs.nixlore.dev>
References: <114970@nixpkgs.nixlore.dev> <114970.patch.b1d4fe6b8443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114970#discussion_r589638911
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/check-manifest/default.nix b/pkgs/development/python-modules/check-manifest/default.nix
> @@ -14,9 +24,20 @@ buildPythonPackage rec {
>      substituteInPlace tests.py --replace "test_build_sdist" "no_test_build_sdist"
>    '';
>  
> -  propagatedBuildInputs = [ build pep517 toml ];

I found it surprising to see that `build` is a runtime dependency. So `check-manifest` is a build-time dependency only, hence it makes more sense it executes `build`. `check-manifest` should typically be in `nativeBuildInputs` in other expressions.
