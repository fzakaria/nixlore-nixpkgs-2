From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printing: Add openFirewall option
Date: Mon, 13 Jun 2022 11:33:09 +0000
Message-ID: <176539.rc895615287@nixpkgs.nixlore.dev>
In-Reply-To: <176539.patch.373bfdaa1315@nixpkgs.nixlore.dev>
References: <176539@nixpkgs.nixlore.dev> <176539.patch.373bfdaa1315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176539#discussion_r895615287
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -453,6 +461,8 @@ in
>  
>      security.pam.services.cups = {};
>  
> +    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 631 ];

This should really take into account every port that is specified in `services.printing.listenAddresses`,
otherwise users specify non-default sockets, use `openFirewall = true` and still have to manage their firewall manually.
