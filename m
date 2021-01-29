From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mkgmap:_4565_=E2=86=92_4600?=
Date: Fri, 29 Jan 2021 20:55:59 +0000
Message-ID: <111182.rc567088723@nixpkgs.nixlore.dev>
In-Reply-To: <111182.patch.4547017e9170@nixpkgs.nixlore.dev>
References: <111182@nixpkgs.nixlore.dev> <111182.patch.4547017e9170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111182#discussion_r567088723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/update.sh b/pkgs/applications/misc/mkgmap/update.sh
> @@ -0,0 +1,7 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl common-updater-scripts
> +
> +set -eu -o pipefail
> +
> +version=`curl -s $2 | sed -n 's#.*\(.*\).*#\1#p'`

```suggestion
version=$(curl -s $2 | sed -n 's#.*<span data-bind="text: current().version">\(.*\)</span>.*#\1#p')
```
