From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 27 Mar 2023 23:16:34 +0000
Message-ID: <169116.rc1149874506@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1149874506
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-networkd.nix b/nixos/tests/systemd-initrd-networkd.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nodes = {
> +    basic = { ... }: {
> +      boot.initrd.network.enable = true;
> +
> +      boot.initrd.systemd = {
> +        enable = true;
> +        network.networks."99-eth0" = {
> +          matchConfig.Name = "eth0";

Will we have predictable interface naming in the initrd and is this just something weird about how our nixos tests do interface naming?
