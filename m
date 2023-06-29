From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add client options
Date: Thu, 29 Jun 2023 12:44:43 +0000
Message-ID: <240522.rc1246570698@nixpkgs.nixlore.dev>
In-Reply-To: <240522.patch.5a1e03975b75@nixpkgs.nixlore.dev>
References: <240522@nixpkgs.nixlore.dev> <240522.patch.5a1e03975b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240522#discussion_r1246570698
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -49,56 +50,166 @@ in {
> [...]
> +        description = lib.mdDoc "Whether to allow LAN access to this node";
>        };
> -      linkConfig = {
> -        Unmanaged = true;
> -        ActivationPolicy = "manual";
> +
> +      otherFlags = mkOption {
> +        type = types.str;

please use `listOf str` and then use `escapeShellArgs`.
