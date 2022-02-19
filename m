From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Sat, 19 Feb 2022 13:54:23 +0000
Message-ID: <152957.rc810493509@nixpkgs.nixlore.dev>
In-Reply-To: <152957.rc790348594@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.rc790348594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r810493509
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +  version = "0.5.2";
> +  src = fetchFromGitHub {
> +    owner = "mapillary";
> +    repo = "OpenSfM";
> +    # Fixing by commit-id until the upstream issues are solved
> +    rev = "2a1c9be07f47f6e26f87fedf8275fcf8ff7b8487";
> +    sha256 = "sha256-CARPFuYypgV1YcqZp//Qws8YrV25Z+w/dWB7MbFAKys=";
> +    fetchSubmodules = true;

I added the changes necessary to use nixpkgs' pybind, but I'm considering reverting them: they used an older version of pybind11 and had their own versions of utilities that have been later introduced upstream (ie in the new pybind11). These are inconsistent
