From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Wed, 03 Nov 2021 09:43:48 +0000
Message-ID: <144013.rc741754832@nixpkgs.nixlore.dev>
In-Reply-To: <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r741754832
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -0,0 +1,165 @@
> [...]
> +        default = "virtio=00:00:00:00:00:00,bridge=vmbr0,firewall=1";
> +        description = ''
> +          Configuration for the default interface. When restoring from VMA, check the
> +          "unique" box to ensure device mac is randomized.
> +        '';
> +      };
> +      serial0 = mkOption {
> +        type = types.enum [ "socket" ];

What is the point if there is only one option? If it's required you can add it unconditionally on line 140.
