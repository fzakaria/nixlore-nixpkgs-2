From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agi: 3.2.0-dev-20220831 -> 3.0.1, switch to stable release
Date: Fri, 16 Sep 2022 10:58:22 +0000
Message-ID: <191395.rc972904435@nixpkgs.nixlore.dev>
In-Reply-To: <191395.patch.49d300292445@nixpkgs.nixlore.dev>
References: <191395@nixpkgs.nixlore.dev> <191395.patch.49d300292445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191395#discussion_r972904435
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/agi/default.nix b/pkgs/tools/graphics/agi/default.nix
> @@ -9,63 +9,69 @@
> [...]
> -      --add-flags "--vm ${jre}/bin/java" \
> -      --add-flags "--jar $out/lib/gapic.jar" \
> -      --add-flags "--adb ${androidenv.androidPkgs_9_0.platform-tools}/bin/adb"
> +    cp -r lib $out
> +
>      for i in 16 32 48 64 96 128 256 512 1024; do
> -      install -D ${src}/icon.png $out/share/icons/hicolor/''${i}x$i/apps/agi.png
> +      install -D ${src}/icon.png $out/share/icons/hicolor/$ix$i/apps/agi.png

Is this intentional? Icons are likely now installed in e.g. `$out/share/icons/hicolor/16/apps` instead of `$out/share/icons/hicolor/16x16/apps`
