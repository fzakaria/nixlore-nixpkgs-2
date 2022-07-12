From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: upgrade faust from qt4 to qt5
Date: Tue, 12 Jul 2022 12:42:08 +0000
Message-ID: <180387.rc918921752@nixpkgs.nixlore.dev>
In-Reply-To: <180387.patch.d42e429910e0@nixpkgs.nixlore.dev>
References: <180387@nixpkgs.nixlore.dev> <180387.patch.d42e429910e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180387#discussion_r918921752
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2alqt.nix b/pkgs/applications/audio/faust/faust2alqt.nix
> @@ -1,15 +1,37 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
> +  wrapBinary = writeText "wrapBinary" ''
> +    source ${makeWrapper}/nix-support/setup-hook
> +    for p in $FILES; do
> +      binary=$(basename --suffix=.dsp "$p")
> +      mv $binary ."$binary"-wrapped

doesn't makeWrapper do all of this moving around on its own?
