From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Tue, 25 Jul 2023 13:42:35 +0000
Message-ID: <245250.rc1273568385@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1272825479@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1272825479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1273568385
X-GitHub-Login: nikstur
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

Ok, let's discuss this in the other PR.
