From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: make AppRun substitutions constistent
Date: Sat, 17 Apr 2021 12:23:27 +0000
Message-ID: <119699.rc615249170@nixpkgs.nixlore.dev>
In-Reply-To: <119699.rc615248117@nixpkgs.nixlore.dev>
References: <119699@nixpkgs.nixlore.dev> <119699.rc615248117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119699#discussion_r615249170
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/crypto-org-wallet.nix b/pkgs/applications/blockchains/crypto-org-wallet.nix
> @@ -20,7 +20,7 @@ in appimageTools.wrapType2 rec {
>      ${imagemagick}/bin/convert ${appimageContents}/${pname}.png -resize 512x512 ${pname}_512.png
>      install -m 444 -D ${pname}_512.png $out/share/icons/hicolor/512x512/apps/${pname}.png
>      substituteInPlace $out/share/applications/${pname}.desktop \
> -      --replace 'Exec=AppRun --no-sandbox %U' "Exec=$out/bin/${pname}"
> +      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U'

It was there before so I decided to keep it.

It allows you to pass arguments to the executable. See https://specifications.freedesktop.org/desktop-entry-spec/latest/ar01s07.html for more info.
