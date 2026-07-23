From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Thu, 23 Jul 2026 18:47:25 +0000
Message-ID: <225601.rc3640565977@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3640565977
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> -          default = null;
> -          description = ''
> -            Enable strict host checking on WebUI.
> +      # I2pd doesn't have an official config validator, but the daemon prints an error and exits
> +      # if some option is misspelled. This approach isn't great yet better than no check at all.
> +      # Note: misspellings in `tunnels.conf` or other kinds of errors aren't caught during build.
> +      # TODO: We're running `${lib.getExe cfg.package}` during the build, what if target arch is different?
> +      validateConfig =

Consider moving this derivation to `system.checks` instead of wrapping the config file. For now, it might be a good idea to conditionally register the test only if the build arch matches the host arch.
