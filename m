From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Thu, 04 Aug 2022 20:18:56 +0000
Message-ID: <182218.rc938213243@nixpkgs.nixlore.dev>
In-Reply-To: <182218.rc938006143@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.rc938006143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r938213243
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, libXtst
> +, libXi
> +, libXrandr
> +, libXinerama
> +}:
> +
> +let
> +  dataDir = "var/lib/xppend1v2";

The default is `/usr/lib/pentablet`, though, and NixOS doesn't like anything under `/usr`. I figured that if it was going to be renamed then we may as well rename it to something that has less chance of conflicting with another driver down the line.
