From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kea: init
Date: Mon, 12 Jul 2021 00:29:10 +0000
Message-ID: <129980.rc667559459@nixpkgs.nixlore.dev>
In-Reply-To: <129980.patch.caf70ceed4f6@nixpkgs.nixlore.dev>
References: <129980@nixpkgs.nixlore.dev> <129980.patch.caf70ceed4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129980#discussion_r667559459
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -0,0 +1,363 @@
> [...]
> +
> +  ctrlAgentConfig = format.generate "kea-ctrl-agent.conf" {
> +    Control-agent = cfg.ctrl-agent.settings;
> +  };
> +  dhcp4Config = format.generate "kea-dhcp4.conf" {
> +    Dhcp4 = cfg.dhcp4.settings;
> +  };
> +  dhcp6Config = format.generate "kea-dhcp4.conf" {

Might be confusing to call both these `kea-dhcp4.conf`.
