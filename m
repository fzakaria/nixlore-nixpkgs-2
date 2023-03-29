From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 29 Mar 2023 00:13:25 +0000
Message-ID: <169116.rc1151272336@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1149874506@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1149874506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1151272336
X-GitHub-Login: ElvishJerricco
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

This was removed in a later commit in the commit titled `systemd-initrd: Automatically configure networking.interfaces`. It should be handled exactly the same way as stage 2 does it. Is there more that needs to be done for predictable interface naming? Could a test be written to ensure it's working properly in more cases?
