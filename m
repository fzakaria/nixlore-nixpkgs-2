From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Sun, 02 Oct 2022 06:49:00 +0000
Message-ID: <184511.rc985189022@nixpkgs.nixlore.dev>
In-Reply-To: <184511.rc962338570@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.rc962338570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r985189022
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
> @@ -0,0 +1,45 @@
> [...]
> +
> +# The driver version required for the specific Playwright version we have is
> +# hard-coded here:
> +# https://github.com/microsoft/playwright-python/blob/v1.25.1/setup.py#L33
> +# Most of the time, this should be the latest stable release of the Node-based
> +# Playwright version, but that isn't a guarantee, so this needs to be specified
> +# as well:
> +DRIVER_VERSION="1.25.0"

Yes, a grep-sed version:

```sh
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl gnugrep gnused gawk nix-prefetch common-updater-scripts

TARGET_VERSION="1.26.1"

setup_py_url="https://github.com/microsoft/playwright-python/raw/v${TARGET_VERSION}/setup.py"

DRIVER_VERSION=$(curl -L "$setup_py_url" | grep '^driver_version =' | sed $'s/^driver_version\s*=\s*[\'"]\([^\'\"]*\)[\'"].*/\\1/')

echo $DRIVER_VERSION
```
