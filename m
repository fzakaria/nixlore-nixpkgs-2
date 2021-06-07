From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: fix darwin build
Date: Mon, 07 Jun 2021 15:16:33 +0000
Message-ID: <126082.rc646689318@nixpkgs.nixlore.dev>
In-Reply-To: <126082.patch.c6598c61e741@nixpkgs.nixlore.dev>
References: <126082@nixpkgs.nixlore.dev> <126082.patch.c6598c61e741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126082#discussion_r646689318
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
> @@ -12,36 +22,62 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $out/share/applications/
> -    sed "s/VERSION/$version/" $src/lib/common-lisp/nyxt/assets/nyxt.desktop > $out/share/applications/nyxt.desktop
> -    for i in 16 32 128 256 512; do
> -      mkdir -p "$out/share/icons/hicolor/''${i}x''${i}/apps/"
> -      cp -f $src/lib/common-lisp/nyxt/assets/nyxt_''${i}x''${i}.png "$out/share/icons/hicolor/''${i}x''${i}/apps/nyxt.png"
> -    done
> -
> -    mkdir -p $out/bin && makeWrapper $src/bin/nyxt $out/bin/nyxt \

This didn't work because `gappsWrapperArgs` is computed at `preFixup`, which happens after `installPhase`.
