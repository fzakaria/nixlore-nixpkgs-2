From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Sat, 08 Jul 2023 18:51:18 +0000
Message-ID: <242098.rc1257335674@nixpkgs.nixlore.dev>
In-Reply-To: <242098.rc1256551245@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.rc1256551245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1257335674
X-GitHub-Login: roberth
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

This is harder to understand for someone who doesn't contribute to nixpkgs or other expressions regularly. `optionals` is idiosyncratic to Nixpkgs `lib`, whereas everyone understand `if` `then` `else`.
