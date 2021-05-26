From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 26 May 2021 08:54:58 +0000
Message-ID: <124055.rc639531656@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.85c7a4a20bc8@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.85c7a4a20bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r639531656
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/update.sh b/pkgs/servers/web-apps/plausible/update.sh
> @@ -0,0 +1,68 @@
> [...]
> +# * Keep `tailwindcss` on version 2.0.1-compat (on `yarn` it will be upgraded due to the `^`).
> +#   This is needed to make sure the entire build still works with `postcss-7` (needed
> +#   by plausible).
> +# * Adjust `file:`-dependencies a bit for the structure inside a Nix build.
> +# * Update hashes for the tarball & the fixed-output drv with all `mix`-dependencies.
> +# * Generate `yarn.lock` & `yarn.nix` in a temporary directory.
> +
> +set -x

```suggestion
set -exuo pipefail
```
