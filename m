From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Sat, 08 Jul 2023 18:50:13 +0000
Message-ID: <242098.rc1257335607@nixpkgs.nixlore.dev>
In-Reply-To: <242098.rc1256550693@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.rc1256550693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1257335607
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -21,13 +22,42 @@ in
> [...]
> +        default =
> +          if cfg.channel.enable
> +          then [
> +            "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
> +            "nixos-config=/etc/nixos/configuration.nix"
> +            "/nix/var/nix/profiles/per-user/root/channels"
> +          ]
> +          else [];

This is not exactly equal to the documented default. Let's keep them in sync, and see other comment.
