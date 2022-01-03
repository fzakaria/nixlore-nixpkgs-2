From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: switch to fetchFromGitHub
Date: Mon, 03 Jan 2022 04:10:25 +0000
Message-ID: <153282.rc777288619@nixpkgs.nixlore.dev>
In-Reply-To: <153282.rc777272089@nixpkgs.nixlore.dev>
References: <153282@nixpkgs.nixlore.dev> <153282.rc777272089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153282#discussion_r777288619
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nxengine-evo/default.nix b/pkgs/games/nxengine-evo/default.nix
> @@ -10,9 +11,11 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/nxengine/nxengine-evo/archive/v${version}.tar.gz";
> -    sha256 = "1xir74l0vrzrpyl7sfqfxp083dakbix26hd0arwf2y57w1mbjas8";
> +  src = fetchFromGitHub {
> +    owner = "nxengine";
> +    repo = "nxengine-evo";
> +    rev = "v${version}";
> +    sha256 = "sha256-krK2b1E5JUMxRoEWmb3HZMNSIHfUUGXSpyb4/Zdp+5A=";

I think the reason for this is `fetchurl` stores a file exactly, `fetchFromGitHub` decompresses it.
