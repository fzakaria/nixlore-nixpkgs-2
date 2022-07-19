From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: make dugite use the `git` in nixpkgs
Date: Tue, 19 Jul 2022 06:50:31 +0000
Message-ID: <177704.rc924122930@nixpkgs.nixlore.dev>
In-Reply-To: <177704.rc906755169@nixpkgs.nixlore.dev>
References: <177704@nixpkgs.nixlore.dev> <177704.rc906755169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177704#discussion_r924122930
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -29,6 +28,12 @@ stdenv.mkDerivation rec {
>      cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
>      cp -a ${appimageContents}/Logseq.desktop $out/share/applications/${pname}.desktop
>  
> +    # remove the `git` in `dugite` because we want the `git` in `nixpkgs`
> +    chmod +w -R $out/share/${pname}/resources/app/node_modules/dugite/git
> +    chmod +w $out/share/${pname}/resources/app/node_modules/dugite
> +    rm -rf $out/share/${pname}/resources/app/node_modules/dugite/git
> +    chmod -w $out/share/${pname}/resources/app/node_modules/dugite

What they do is not exactly the same.

`chmod +w -R $out/share/${pname}/resources/app/node_modules/dugite`
will recurse into other dirs besides `git`.

But maybe it's not a big problem... I don't know
