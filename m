From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Tue, 04 Aug 2026 19:40:06 +0000
Message-ID: <225601.rc3715637971@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3715637971
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> +
> +            echo Checking ${configPath}
> +            ${lib.getExe cfg.package} --loglevel=error --datadir=/build --conf=${configPath} 2>&1 \
> +              | grep 'unrecognised option' \
> +              | tee /build/check-output \
> +              &
> +
> +            sleep 2

Instead of relying on a 2 second timer, maybe it would be possible to find an expected string that usually comes after the validation stage, and make use of GNU expect to match string in a harness?
