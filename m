From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Mon, 17 Jul 2023 19:23:13 +0000
Message-ID: <242098.rc1265805476@nixpkgs.nixlore.dev>
In-Reply-To: <242098.rc1256551245@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.rc1256551245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1265805476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -21,13 +22,42 @@ in
> [...]
> +        defaultText = ''
> +          if nix.channel.enable
> +          then [
> +            "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
> +            "nixos-config=/etc/nixos/configuration.nix"
> +            "/nix/var/nix/profiles/per-user/root/channels"
> +          ]
> +          else [];

we had multiple treewide replacement for this already, so I don't think we should add new candidates for this
