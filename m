From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Wed, 17 May 2023 15:11:23 +0000
Message-ID: <215561.rc1196680405@nixpkgs.nixlore.dev>
In-Reply-To: <215561.rc1195585412@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.rc1195585412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1196680405
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2jaqt.nix b/pkgs/applications/audio/faust/faust2jaqt.nix
> @@ -17,10 +19,35 @@ faust.wrapWithBuildEnv {
> [...]
> +  # append the wrapping code to the compilation script (cat line)
> +  # prevent the qmake error when running the script (sed line)
> +  preFixup = ''
> +    for script in "$out"/bin/*; do
> +      echo $script
> +      cat ${wrapBinary} >> $script
> +      sed -i "/QMAKE=/c\ QMAKE="${qtbase.dev}/bin/qmake"" $script
> +    done

That leaves me with:
```bash
source /nix/store/l84drzijhk1ilnn3yvv2r42wh2lj43ni-make-shell-wrapper-hook/nix-support/setup-hook
for p in $FILES; do
  workpath=$PWD
  cd -- "$(dirname "$p")"
  binary=$(basename --suffix=.dsp "$p")
  mv $binary ."$binary"-wrapped
  makeWrapper "./.$binary-wrapped" ".$binary-temp" --set QT_PLUGIN_PATH "/nix/store/rzp9gihz7rfg9l59gjpzavy2wrg7vjdj-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins"
  mv ".$binary-temp" "$binary"
  sed -i $binary -e s@exec@cd /nix/store/smcpmkfc7bx90ry7wmr6nckg83anjj0k-stdenv-linux && exec@g
  cd $workpath
done
```
