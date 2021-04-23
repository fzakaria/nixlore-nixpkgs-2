From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.vnstat: homedir -> statedir
Date: Fri, 23 Apr 2021 22:33:04 +0000
Message-ID: <119914.rc619526474@nixpkgs.nixlore.dev>
In-Reply-To: <119914.rc619181082@nixpkgs.nixlore.dev>
References: <119914@nixpkgs.nixlore.dev> <119914.rc619181082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119914#discussion_r619526474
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

ok, that makes more sense :D
