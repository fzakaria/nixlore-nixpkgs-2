From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add updateScript to various packages
Date: Wed, 17 May 2023 07:38:50 +0000
Message-ID: <231747.rc1196073807@nixpkgs.nixlore.dev>
In-Reply-To: <231747.patch.e9d18d364409@nixpkgs.nixlore.dev>
References: <231747@nixpkgs.nixlore.dev> <231747.patch.e9d18d364409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231747#discussion_r1196073807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/update.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/update.nix
> @@ -0,0 +1,58 @@
> [...]
> +}:
> +
> +writeShellScript "update-${pname}" ''
> +  PATH="${lib.makeBinPath [ coreutils curl gnugrep gnused gnupg nix common-updater-scripts ]}"
> +  set -euo pipefail
> +
> +  url=${baseUrl}
> +  version=`curl -s $url \

```suggestion
  version=$(curl -s $url \
```
