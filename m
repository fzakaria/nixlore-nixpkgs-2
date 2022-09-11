From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sun, 11 Sep 2022 07:23:37 +0000
Message-ID: <189091.rc967774659@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc959434995@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc959434995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r967774659
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +      runHook preBuild
> +
> +      ln -sv "${nodeModules}/node_modules" node_modules
> +      XDG_DATA_DIRS="$XDG_DATA_DIRS:${dataDirPaths}" \
> +          node_modules/@gi.ts/cli/bin/run config --lock
> +      node_modules/@gi.ts/cli/bin/run generate
> +      rollup -c
> +      glib-compile-schemas ./resources/schemas --targetdir=./dist/schemas/

fixed
