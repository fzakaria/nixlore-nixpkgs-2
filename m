From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Fri, 30 Jul 2021 17:40:41 +0000
Message-ID: <132082.rc680117249@nixpkgs.nixlore.dev>
In-Reply-To: <132082.patch.5c87dcdc0be1@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.patch.5c87dcdc0be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r680117249
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    systemd.tmpfiles.rules = mkAfter [
> +      "d /run/nordvpn 0770 root nordvpn"
> +      # Maybe there is a better way to address this?
> +      "d /var/lib/nordvpn/ 0770 root nordvpn"
> +    ];
> +
> +    nixpkgs.config.allowUnfree = true;

Force the sysadmin to explicitly choose this. Do not explicitly set it for them.
