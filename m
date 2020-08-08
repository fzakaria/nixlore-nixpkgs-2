From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Sat, 08 Aug 2020 11:59:43 +0000
Message-ID: <94862.rc467458225@nixpkgs.nixlore.dev>
In-Reply-To: <94862.r463798721@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev> <94862.r463798721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#discussion_r467458225
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,185 @@
> [...]
> +
> +      tags = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        description = "Tags to place on the shipped log messages";
> +      };
> +
> +      stateDir = mkOption {

Does specifying the name of a directory actually provide any value? If you're locking to `/var/lib` I would suggest there isn't much value in having this configurable.
