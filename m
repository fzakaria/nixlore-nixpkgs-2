From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Enable networkd by default
Date: Wed, 23 Nov 2022 15:17:07 +0000
Message-ID: <202488.rc1030569226@nixpkgs.nixlore.dev>
In-Reply-To: <202488.patch.9f29b70534a0@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev> <202488.patch.9f29b70534a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488#discussion_r1030569226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -74,6 +74,7 @@ in
>          enable = true;
>        }
>        (mkIf cfg.useDHCP {
> +        wait-online.anyInterface = lib.mkDefault true;

I frequently see problems with wait-online timing out already because it tracks to many interfaces. Wouldn't this make this worse?
