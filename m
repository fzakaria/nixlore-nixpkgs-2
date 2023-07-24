From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Mon, 24 Jul 2023 23:16:20 +0000
Message-ID: <245250.rc1272845871@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1272825364@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1272825364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1272845871
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/appliance-gpt-image.nix b/nixos/tests/appliance-gpt-image.nix
> @@ -0,0 +1,114 @@
> [...]
> +    imports = [ ../modules/image/gpt.nix ];
> +
> +    virtualisation.directBoot.enable = false;
> +    virtualisation.mountHostNixStore = false;
> +    virtualisation.useEFIBoot = true;
> +
> +    # Disable boot loaders because we install one "manually".
> +    boot.loader.grub.enable = false;

Just add a `# TODO(raitobezarius): revisit this when #244907 lands`
