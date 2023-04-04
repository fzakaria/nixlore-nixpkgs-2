From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Tue, 04 Apr 2023 22:05:39 +0000
Message-ID: <222633.rc1157814438@nixpkgs.nixlore.dev>
In-Reply-To: <222633.patch.193816c52ebe@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.patch.193816c52ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1157814438
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    fi
> +  '';
> +  mainProgram = if stdenv.hostPlatform.system == "i686-linux" then "etl.i386" else "etl.x86_64";
> +in stdenv.mkDerivation rec {
> +  pname = pkgname;
> +  inherit version;
> +
> +  src = fetchgit {

to fetch from github, we recommand fetchFromGitHub because it downloads an archive instead of using git, which is more effecient. Also more robust to github changes.
