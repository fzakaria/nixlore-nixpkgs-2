From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Enable networkd by default
Date: Wed, 23 Nov 2022 15:58:26 +0000
Message-ID: <202488.rc1030617617@nixpkgs.nixlore.dev>
In-Reply-To: <202488.rc1030569226@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev> <202488.rc1030569226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488#discussion_r1030617617
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -74,6 +74,7 @@ in
>          enable = true;
>        }
>        (mkIf cfg.useDHCP {
> +        wait-online.anyInterface = lib.mkDefault true;

No, this does the exact opposite. Its just waits for any of the interfaces to come online.
