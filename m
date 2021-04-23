From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.vnstat: homedir -> statedir
Date: Fri, 23 Apr 2021 21:43:22 +0000
Message-ID: <119914.rc619510291@nixpkgs.nixlore.dev>
In-Reply-To: <119914.rc619181082@nixpkgs.nixlore.dev>
References: <119914@nixpkgs.nixlore.dev> <119914.rc619181082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119914#discussion_r619510291
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vnstat.nix b/nixos/modules/services/monitoring/vnstat.nix
> @@ -6,21 +6,19 @@ let
> [...]
> -      description = "vnstat daemon user";
> -      home = "/var/lib/vnstat";
> -      createHome = true;
> +
> +    environment.systemPackages = [ pkgs.vnstat ];
> +
> +    users = {
> +      groups.vnstatd.members = [ "vnstatd" ];

jup, that works
(the `extraGroups` line doesn't seem to affect the effects i'm seeing, but i guess it can't hurt to be verbose)
