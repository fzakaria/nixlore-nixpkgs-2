From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Mon, 11 Jul 2022 16:04:42 +0000
Message-ID: <176140.rc918110913@nixpkgs.nixlore.dev>
In-Reply-To: <176140.patch.2fd3e6928e18@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev> <176140.patch.2fd3e6928e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#discussion_r918110913
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    sha256 = "sha256-sLNO4vkmlirsqJmCV9YWpyNnIiigU1KMls7rOgWgSmQ=";
> +  };
> +  sourceRoot = "source/desktop_version";
> +  dataZip = fetchurl {
> +    url = https://thelettervsixtim.es/makeandplay/data.zip;
> +    name = "data.zip";
> +    sha256 = "sha256-b6483sBgYtBYJ9QYHEOBU/PqOQBDekTbc7zSl5n+V+A=";
> +    meta.license = lib.licenses.unfree;

I'm _really_ unsure whether this works, but I did find two packages that have done this.
`uboot` (ubootOdroidC2 firmwareBlobs) and `sane` (epjitsu).
EDIT: It seems it does, `nix-shell -p sane-drivers.epjitsu` (which is just a `fetchFromGitHub` with a `meta.license = lib.licenses.unfree;`) warns me that I need to enable unfree packages, then downloads the source from GitHub.
