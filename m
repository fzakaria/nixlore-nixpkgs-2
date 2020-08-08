From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Sat, 08 Aug 2020 13:44:41 +0000
Message-ID: <94862.rc467466427@nixpkgs.nixlore.dev>
In-Reply-To: <94862.rc467458225@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev> <94862.rc467458225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#discussion_r467466427
X-GitHub-Login: lejonet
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

I changed so that its a full path, and removed the assertion that checked for leading /
