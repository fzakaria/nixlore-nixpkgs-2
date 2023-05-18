From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Thu, 18 May 2023 13:24:57 +0000
Message-ID: <215561.rc1197823436@nixpkgs.nixlore.dev>
In-Reply-To: <215561.rc1195587718@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.rc1195587718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1197823436
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2alqt.nix b/pkgs/applications/audio/faust/faust2alqt.nix
> @@ -1,15 +1,43 @@
> [...]
> +  # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
> +  wrapBinary = writeText "wrapBinary" ''
> +    source ${makeWrapper}/nix-support/setup-hook
> +    for p in $FILES; do
> +      workpath=$(pwd)
> +      cd -- "$(dirname "$p")"
> +      binary=$(basename --suffix=.dsp "$p")
> +      mv $binary ."$binary"-wrapped

I cleaned up this part too now.
When you use ``wrapProgram``, the double ``mv`` is not needed anymore.
