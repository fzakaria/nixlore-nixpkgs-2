From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Fri, 07 Jul 2023 22:15:29 +0000
Message-ID: <242098.rc1256551245@nixpkgs.nixlore.dev>
In-Reply-To: <242098.patch.a1d0ee8c5054@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.patch.a1d0ee8c5054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1256551245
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

```suggestion
         lib.optionals cfg.channel.enable [
           "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
           "nixos-config=/etc/nixos/configuration.nix"
           "/nix/var/nix/profiles/per-user/root/channels"
         ];
```
