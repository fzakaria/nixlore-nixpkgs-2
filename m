From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/octoprint: add openFirewall option
Date: Thu, 01 Dec 2022 13:43:43 +0000
Message-ID: <201052.rc1037124354@nixpkgs.nixlore.dev>
In-Reply-To: <201052.patch.6de9ec5969ca@nixpkgs.nixlore.dev>
References: <201052@nixpkgs.nixlore.dev> <201052.patch.6de9ec5969ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201052#discussion_r1037124354
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
> @@ -128,6 +134,8 @@ in
>        };
>      };
>  
> +    networking.firewall = mkIf cfg.openFirewall {

`networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];` looks better to me
