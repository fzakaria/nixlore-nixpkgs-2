From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Wed, 28 Jan 2026 21:22:36 +0000
Message-ID: <225601.rc2738669720@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc2732767715@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc2732767715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2738669720
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -7,783 +7,565 @@
> [...]
> +          PrivateDevices = true;
> +          ProtectKernelTunables = true;
> +          ProtectControlGroups = true;
> +          NoNewPrivileges = true;
> +          MemoryDenyWriteExecute = true;
> +          LockPersonality = true;
> +          SystemCallFilter = "@system-service";
> +          RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";

@one-d-wide ohh ok i did NOT think about that. thanks a lot for your in-depth research in this :)
