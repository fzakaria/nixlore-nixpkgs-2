From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Mon, 03 Apr 2023 11:17:23 +0000
Message-ID: <215561.rc1155824370@nixpkgs.nixlore.dev>
In-Reply-To: <215561.rc1155817966@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.rc1155817966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1155824370
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2alqt.nix b/pkgs/applications/audio/faust/faust2alqt.nix
> @@ -1,15 +1,39 @@
> [...]
> +    source ${makeWrapper}/nix-support/setup-hook
> +    for p in $FILES; do
> +      binary=$(basename --suffix=.dsp "$p")
> +      mv $binary ."$binary"-wrapped
> +      makeWrapper ./."$binary"-wrapped ."$binary"-temp  --set QT_PLUGIN_PATH "${qtbase}/${qtbase.qtPluginPrefix}"
> +      mv ."$binary"-temp $binary
> +    done
> +  '';

I think we had some trouble getting that to work in #180387, but it probably is, yes.
