From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lsd2dsl:_0.5.2_=E2=86=92_0.5.4?=
Date: Thu, 19 Aug 2021 19:47:08 +0000
Message-ID: <134364.rc692435784@nixpkgs.nixlore.dev>
In-Reply-To: <134364.rc692424765@nixpkgs.nixlore.dev>
References: <134364@nixpkgs.nixlore.dev> <134364.rc692424765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134364#discussion_r692435784
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lsd2dsl/default.nix b/pkgs/applications/misc/lsd2dsl/default.nix
> @@ -18,12 +18,23 @@ mkDerivation rec {
> [...]
>      install -Dm755 console/lsd2dsl gui/lsd2dsl-qtgui -t $out/bin
> -  '' + lib.optionalString stdenv.isDarwin ''
> +  '' + (if stdenv.isDarwin then ''
>      wrapQtApp $out/bin/lsd2dsl
>      wrapQtApp $out/bin/lsd2dsl-qtgui
> -  '';
> +  '' else ''
> +    install -Dm644 {${desktopItem},$out}/share/applications/lsd2dsl.desktop

Thanks, didn't know about copyDesktopItems.
