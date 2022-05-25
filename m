From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Wed, 25 May 2022 20:57:39 +0000
Message-ID: <153275.rc882109983@nixpkgs.nixlore.dev>
In-Reply-To: <153275.patch.3beecc85069d@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.patch.3beecc85069d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r882109983
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh b/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
> @@ -1,17 +0,0 @@
> -findGdkPixbufLoaders() {

One use case that still is ¿not covered? is the use of loaders during `build`/`checkPhase`. Previously `findGdkPixbufLoaders` had us covered but now we need to set the environment variable manually. But maybe it is okay? **Edit:** Actually, that makes using `nix-shell` inconvenient compared to just `nix-shell -I nixpkgs=$PWD -p gdk-pixbuf -p librsvg --run 'gdk-pixbuf-thumbnailer test.svg test.png'`. So perhaps we might actually retain this setup hook just doing `addToSearchPath`.
