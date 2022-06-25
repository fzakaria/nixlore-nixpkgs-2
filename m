From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldtk: init at 1.1.3
Date: Sat, 25 Jun 2022 22:35:29 +0000
Message-ID: <178896.rc906730929@nixpkgs.nixlore.dev>
In-Reply-To: <178896.rc906551850@nixpkgs.nixlore.dev>
References: <178896@nixpkgs.nixlore.dev> <178896.rc906551850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178896#discussion_r906730929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ldtk/default.nix b/pkgs/applications/editors/ldtk/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/deepnight/ldtk/releases/download/v${version}/ubuntu-distribution.zip";
> +    sha256 = "sha256-qw7+4k4IH2+9DX4ny8EBbSlyXBrk/y91W04+zWPGupk=";
> +  };
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  buildInputs = [ appimage-run ];

> Nonetheless it is not a veto or avoidance of precompiled based packaging "at all costs".

If the package is using a standard build system (make, autotools, cmake, etc), has good nixpkgs support (eg not maven, gradle, javascript) and is not proprietary, then fetching a precompiled binary is not acceptable. Some packages are really cumbersome to build where we can make exceptions on a case by case basis.


> Sometimes both source-based and precompiled packages are used in Nixpkgs. Obviously they can't have the same exact name in `all-packages.nix`.

Yes but that is not the case here. All packages that only have one variant don't get a suffix. Also we should only maintain two versions if the compiled version has major drawbacks.
