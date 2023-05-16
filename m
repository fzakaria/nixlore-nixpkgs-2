From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Tue, 16 May 2023 19:09:15 +0000
Message-ID: <215561.rc1195587288@nixpkgs.nixlore.dev>
In-Reply-To: <215561.patch.d58c684ecfcf@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.patch.d58c684ecfcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1195587288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2alqt.nix b/pkgs/applications/audio/faust/faust2alqt.nix
> @@ -1,15 +1,43 @@
> [...]
> +  wrapBinary = writeText "wrapBinary" ''
> +    source ${makeWrapper}/nix-support/setup-hook
> +    for p in $FILES; do
> +      workpath=$(pwd)
> +      cd -- "$(dirname "$p")"
> +      binary=$(basename --suffix=.dsp "$p")
> +      mv $binary ."$binary"-wrapped
> +      makeWrapper ./."$binary"-wrapped ."$binary"-temp  --set QT_PLUGIN_PATH "${qtbase}/${qtbase.qtPluginPrefix}"

```suggestion
      makeWrapper "./.$binary-wrapped" ".$binary-temp" --set QT_PLUGIN_PATH "${qtbase}/${qtbase.qtPluginPrefix}"
```
