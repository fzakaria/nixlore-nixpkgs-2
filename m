From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Sun, 23 Apr 2023 22:31:40 +0000
Message-ID: <187507.rc1174662468@nixpkgs.nixlore.dev>
In-Reply-To: <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r1174662468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -74,20 +149,25 @@ in {
> [...]
> -        allowedUDPPortRanges = [ { from = 27031; to = 27036; } ];
> +        allowedTCPPorts = [27036];
> +        allowedUDPPortRanges = [
> +          {
> +            from = 27031;
> +            to = 27036;
> +          }
> +        ];

Please revert the formatting changes.
