From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Mon, 03 Apr 2023 14:12:10 +0000
Message-ID: <215561.rc1156022994@nixpkgs.nixlore.dev>
In-Reply-To: <215561.rc1155817966@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.rc1155817966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1156022994
X-GitHub-Login: K900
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

Is the compiler something that runs at _runtime_? So this package is just the compiler, and it's its outputs that need wrapping?
