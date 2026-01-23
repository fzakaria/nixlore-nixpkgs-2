From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Fri, 23 Jan 2026 18:49:54 +0000
Message-ID: <225601.rc2722435239@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc2722417932@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc2722417932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2722435239
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -7,783 +7,558 @@
> [...]
> +          ProtectHome = true;
> +          PrivateDevices = true;
> +          ProtectKernelTunables = true;
> +          ProtectControlGroups = true;
> +          NoNewPrivileges = true;
> +          MemoryDenyWriteExecute = true;
> +          LockPersonality = true;
> +          SystemCallFilter = "@system-service";

Hm, I see where you're going, but I don't think this's a good solution. There might be an unlikely branch you didn't covered that would crash when executed. Also different systems, different architectures...
