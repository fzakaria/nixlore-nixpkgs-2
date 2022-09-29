From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Thu, 29 Sep 2022 09:30:06 +0000
Message-ID: <184511.rc983302838@nixpkgs.nixlore.dev>
In-Reply-To: <184511.rc962338570@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.rc962338570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r983302838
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

One hacky way to get the version from the source repo:

```sh
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl gnused gawk python3 python3Packages.wheel python3Packages.setuptools nix-prefetch common-updater-scripts

TARGET_VERSION="1.26.1"

curl -LO "https://github.com/microsoft/playwright-python/archive/refs/tags/v${TARGET_VERSION}.tar.gz"
tar xfz "v${TARGET_VERSION}.tar.gz"
cd "playwright-python-${TARGET_VERSION}"
# Mock out the setup function from setuptools
echo 'def setup(**attrs): pass' > setuptools.py
DRIVER_VERSION=$(python -c 'import setup; print(setup.driver_version)')
cd -

echo $DRIVER_VERSION
```

Gives "1.26.1" at the end when I run this.
