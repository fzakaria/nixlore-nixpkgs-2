From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alps: fixes for service hardening and Hydra failure
Date: Mon, 21 Nov 2022 16:21:50 +0000
Message-ID: <202187.rc1028260924@nixpkgs.nixlore.dev>
In-Reply-To: <202187.rc1028027903@nixpkgs.nixlore.dev>
References: <202187@nixpkgs.nixlore.dev> <202187.rc1028027903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202187#discussion_r1028260924
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -98,11 +98,11 @@ in {
>  
>        serviceConfig = {
>          ExecStart = "${cfg.package}/bin/alps ${escapeShellArgs cfg.args}";
> +        AmbientCapabilities = "";
> +        CapabilityBoundingSet = "";

Specifying both gives a lower score in `systemd-analyze security` :wink:
