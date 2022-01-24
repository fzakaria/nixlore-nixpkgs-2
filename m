From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tautulli: add option to open firewall
Date: Mon, 24 Jan 2022 01:06:04 +0000
Message-ID: <152159.rc790360700@nixpkgs.nixlore.dev>
In-Reply-To: <152159.r860404557@nixpkgs.nixlore.dev>
References: <152159@nixpkgs.nixlore.dev> <152159.r860404557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152159#discussion_r790360700
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tautulli.nix b/nixos/modules/services/misc/tautulli.nix
> @@ -74,6 +78,10 @@ in
>        };
>      };
>  
> +    networking.firewall = mkIf cfg.openFirewall {

Minor nit, but this can be changed to simply `networking.firewall.allowedTCPPorts = mkIf ...`
