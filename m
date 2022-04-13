From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: systemd: initrd: add support for luks
Date: Wed, 13 Apr 2022 09:18:09 +0000
Message-ID: <167231.rc849266609@nixpkgs.nixlore.dev>
In-Reply-To: <167231.patch.d97a8c47e764@nixpkgs.nixlore.dev>
References: <167231@nixpkgs.nixlore.dev> <167231.patch.d97a8c47e764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167231#discussion_r849266609
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-systemd-luks.nix b/nixos/modules/system/boot/initrd-systemd-luks.nix
> @@ -0,0 +1,50 @@
> [...]
> +      additionalUpstreamUnits = [
> +        "cryptsetup-pre.target"
> +        "cryptsetup.target"
> +        "remote-cryptsetup.target"
> +      ];
> +
> +      initrdBin = [
> +        pkgs.cryptsetup

I don't believe this is necessary unless you're only adding it for use in emergency mode. Systemd has its own cryptsetup binary that it uses.
