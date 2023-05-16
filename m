From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Tue, 16 May 2023 19:51:35 +0000
Message-ID: <215561.rc1195629293@nixpkgs.nixlore.dev>
In-Reply-To: <215561.rc1195585412@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.rc1195585412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1195629293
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

Thanks for the review!
When I try these suggestions regarding wrapping, I end up with:
```bash
source /nix/store/7w5cmms8sh5pv70xgz2ysmhgdi12nwyf-make-shell-wrapper-hook/nix-support/setup-hook
for p in ; do
  workpath=/build/source
  cd -- .
  binary=
  mv  .-wrapped
  makeWrapper ./.-wrapped .-temp  --set QT_PLUGIN_PATH /nix/store/rb7gbnldym6dphxam2znp9kiw3flzw8n-qtbase-5.15.8-bin/lib/qt-5.15.8/plugins
  mv .-temp
  sed -i  -e 's@exec@cd /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux \&\& exec@g'
  cd
done
```
While I need:
```bash
source /nix/store/7w5cmms8sh5pv70xgz2ysmhgdi12nwyf-make-shell-wrapper-hook/nix-support/setup-hook
for p in $FILES; do
  workpath=$(pwd)
  cd -- "$(dirname "$p")"
  binary=$(basename --suffix=.dsp "$p")
  mv $binary ."$binary"-wrapped
  makeWrapper ./."$binary"-wrapped ."$binary"-temp  --set QT_PLUGIN_PATH "/nix/store/rb7gbnldym6dphxam2znp9kiw3flzw8n-qtbase-5.15.8-bin/lib/qt-5.15.8/plugins"
  mv ."$binary"-temp $binary
  sed -i $binary -e 's@exec@cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" \&\& exec@g'
  cd $workpath
done
```
