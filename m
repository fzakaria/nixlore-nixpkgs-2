From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthingtray: 1.1.3 -> 1.1.20
Date: Fri, 27 May 2022 12:37:31 +0000
Message-ID: <174875.rc883574765@nixpkgs.nixlore.dev>
In-Reply-To: <174875.rc883423881@nixpkgs.nixlore.dev>
References: <174875@nixpkgs.nixlore.dev> <174875.rc883423881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174875#discussion_r883574765
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtforkawesome/default.nix b/pkgs/development/libraries/qtforkawesome/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    qttools
> +    perl
> +    perl.pkgs.YAML
> +  ];
> +  cmakeFlags = [
> +    "-DFORK_AWESOME_FONT_FILE=${fork_awesome_release}/fonts/forkawesome-webfont.woff2"

> In case you're missing icons, make sure freetype is configured with brotli support or use the ttf file. (I'm just saying because looking at [`aadd312`/pkgs/development/libraries/freetype/default.nix](https://github.com/NixOS/nixpkgs/blob/aadd312b18d4bb833adadd5cb0f49dbd83c9a344/pkgs/development/libraries/freetype/default.nix) I'm not sure whether brotli is enabled.)

Thanks, I haven't noticed any difference in the app's appearance, so I thought everything was ok, until I saw the missing icons in `syncthingtray --windowed`.
