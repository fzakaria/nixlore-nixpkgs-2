From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Mon, 03 Apr 2023 14:09:53 +0000
Message-ID: <215561.rc1156019736@nixpkgs.nixlore.dev>
In-Reply-To: <215561.rc1155817966@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.rc1155817966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1156019736
X-GitHub-Login: magnetophon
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

I just noticed that this wrapper only works when called from the directory containing the ``.dsp`` source file.
Ideas on how to fix it are very welcome.
