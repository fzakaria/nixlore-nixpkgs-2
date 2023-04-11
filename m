From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Tue, 11 Apr 2023 21:01:13 +0000
Message-ID: <169116.rc1163330504@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163241251@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163241251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1163330504
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
> @@ -8,25 +8,48 @@ let
> [...]
> -        ip link
> -        ip link show eth0 ${if predictable then "&&" else "||"} exit 1
> -      '';
> +      boot.initrd.postDeviceCommands = script;
> +
> +      boot.initrd.systemd = {
> +        enable = systemdStage1;
> +        initrdBin = [ pkgs.iproute ];

I think it's because they have `allowAliases = false;` in this `nixpkgs.config`. (I think this because I hit issues like this too sometimes with that option set, and the is a corresponding line in `pkgs/top-level/aliases.nix`.
