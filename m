From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin(go-packages): init at 20.8
Date: Thu, 09 Feb 2023 04:19:47 +0000
Message-ID: <213522.rc1100965661@nixpkgs.nixlore.dev>
In-Reply-To: <213522.rc1094630959@nixpkgs.nixlore.dev>
References: <213522@nixpkgs.nixlore.dev> <213522.rc1094630959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213522#discussion_r1100965661
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/go-lib/default.nix b/pkgs/desktops/deepin/go-package/go-lib/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, gdk-pixbuf
> +, pulseaudio
> +, mobile-broadband-provider-info
> +, runtimeShell
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "go-lib";

deepin is a debian-based distribution, and the deb packaging system does not support go mod perfectly
deepin developers basically do not use go mod to manage dependencies，we can find `export GO111MODULE=off` in Makefile
It looks like [Decodetalkers](https://github.com/Decodetalkers)  is working on this https://github.com/linuxdeepin/go-lib/pull/83
