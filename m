From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: make AppRun substitutions constistent
Date: Sat, 17 Apr 2021 12:12:41 +0000
Message-ID: <119699.rc615248117@nixpkgs.nixlore.dev>
In-Reply-To: <119699.patch.28de4ac62a98@nixpkgs.nixlore.dev>
References: <119699@nixpkgs.nixlore.dev> <119699.patch.28de4ac62a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119699#discussion_r615248117
X-GitHub-Login: Patryk27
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

Out of curiosity, why `%U` is now inside the `Exec`, too?
