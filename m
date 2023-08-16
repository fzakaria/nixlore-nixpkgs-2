From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] path-of-building: 2.31.1 -> 2.31.2, clean up
Date: Wed, 16 Aug 2023 09:14:30 +0000
Message-ID: <249488.rc1295613420@nixpkgs.nixlore.dev>
In-Reply-To: <249488.patch.94f0eeeb0397@nixpkgs.nixlore.dev>
References: <249488@nixpkgs.nixlore.dev> <249488.patch.94f0eeeb0397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249488#discussion_r1295613420
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/path-of-building/default.nix b/pkgs/games/path-of-building/default.nix
> @@ -1,63 +1,66 @@
> [...]
> -
> -  src = fetchFromGitHub {
> -    owner = "ernstp";
> -    repo = "pobfrontend";
> -    rev = "9faa19aa362f975737169824c1578d5011487c18";
> -    hash = "sha256-zhw2PZ6ZNMgZ2hG+a6AcYBkeg7kbBHNc2eSt4if17Wk=";
> -  };
> +  data = stdenv.mkDerivation(finalAttrs: {

`finalAttrs` is more consistent in the presence of overrides, and it's what things seem to be moving towards.
