From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Mon, 22 May 2023 12:38:36 +0000
Message-ID: <215561.rc1200459444@nixpkgs.nixlore.dev>
In-Reply-To: <215561.rc1195585412@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.rc1195585412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1200459444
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

I wouldn't know what to do, so if you think you can merge as is, please do!
