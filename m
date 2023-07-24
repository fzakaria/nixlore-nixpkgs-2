From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Mon, 24 Jul 2023 22:36:04 +0000
Message-ID: <245250.rc1272825600@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1272825479@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1272825479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1272825600
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/appliance-gpt-image.nix b/nixos/tests/appliance-gpt-image.nix
> @@ -0,0 +1,114 @@
> [...]
> +    virtualisation.useEFIBoot = true;
> +
> +    # Disable boot loaders because we install one "manually".
> +    boot.loader.grub.enable = false;
> +
> +    virtualisation.fileSystems = lib.mkForce {
> +      "/" = {
> +        device = "/dev/disk/by-partlabel/${rootParitionlabel}";

Don't you just need to override `virtualisation.rootDevice` here?
