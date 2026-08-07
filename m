From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Fri, 07 Aug 2026 19:55:58 +0000
Message-ID: <225601.rc3738411053@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc3715852889@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc3715852889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3738411053
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> +        configPath:
> +        pkgs.runCommand "check-i2pd.conf" { }
> +          # sh
> +          ''
> +            set -euo pipefail
> +
> +            echo Checking ${configPath}
> +            ${lib.getExe cfg.package} --loglevel=error --datadir=/build --conf=${configPath} 2>&1 \

Wow, I always thought unsandboxed builds were pretty much deprecated for linux targets.

I2pd has options to toggle ipv4 and ipv6 connectivity. Checking it under strace with the both option off, it does seem to suppress the outgoing connectivity. The persistent ports could be forced to autoassign by setting them to 0 from the cli.
