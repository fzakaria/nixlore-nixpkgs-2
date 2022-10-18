From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 18:12:00 +0000
Message-ID: <196624.rc998564010@nixpkgs.nixlore.dev>
In-Reply-To: <196624.patch.290d7b281960@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.patch.290d7b281960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998564010
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  jdks ? [jdk jdk8],
> +}: let
> +  libnbtplusplus = fetchFromGitHub {
> +    owner = "ljfa-ag";
> +    repo = "libnbtplusplus";
> +    rev = "v2.5";
> +    sha256 = "sha256-4PHKPbWIWAy9ym25M4SnllTkrqnR+g/0AOqyMBZcdX4=";
> +  };

Upstream version of libnbtplusplus breaks link-time-optimizations in Prism Launcher.
Apart from that there have been a few modifications ever since it was originally forked by the MultiMC project. That's why I would propose to keep using our fork.

See https://github.com/PrismLauncher/libnbtplusplus/compare/c7cb857c2fe0a066011cf7d2a8f82eb025d86fec...PrismLauncher:libnbtplusplus:master
