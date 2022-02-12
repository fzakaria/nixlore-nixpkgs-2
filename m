From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioztat: init at 1.1.0
Date: Sat, 12 Feb 2022 13:22:52 +0000
Message-ID: <157344.rc805160853@nixpkgs.nixlore.dev>
In-Reply-To: <157344.patch.13f55bab1b1c@nixpkgs.nixlore.dev>
References: <157344@nixpkgs.nixlore.dev> <157344.patch.13f55bab1b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157344#discussion_r805160853
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ioztat/default.nix b/pkgs/tools/filesystems/ioztat/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      operations issued in the current reporting interval. Viewing these
> +      statistics at the individual dataset level allows system administrators
> +      to identify storage "hot spots" in larger multi-tenant
> +      systems -- particularly those with many VMs or containers operating
> +      essentially independent workloads.
> +    '';
> +    license = licenses.bsd2;
> +    platforms = [ platforms.linux platforms.freebsd ];

`meta.platforms` should be removed or correctly set with `platforms = with lib.platforms; linux ++ freebsd;`:
```
nix-build -A pkgs.ioztat
error: Package ‘ioztat-1.1.0’ in /nixpkgs/pkgs/tools/filesystems/ioztat/default.nix:38 is not supported on ‘x86_64-linux’, refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```
