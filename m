From: "akkesm" <akkesm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passky-desktop: 7.1.0 -> 8.1.1
Date: Thu, 05 Oct 2023 21:56:02 +0000
Message-ID: <207730.rc1348028037@nixpkgs.nixlore.dev>
In-Reply-To: <207730.rc1347144165@nixpkgs.nixlore.dev>
References: <207730@nixpkgs.nixlore.dev> <207730.rc1347144165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207730#discussion_r1348028037
X-GitHub-Login: akkesm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passky-desktop/default.nix b/pkgs/applications/misc/passky-desktop/default.nix
> @@ -1,59 +1,66 @@
> [...]
> +      mkdir -p "$out/share/icons/hicolor/''${resolution}/apps"
> +      ln -s "$icon" "$out/share/icons/hicolor/''${resolution}/apps/passky.png"
> +    done
>  
> -  darwin = stdenv.mkDerivation {
> -    inherit pname version src meta;
> +    mkdir "$out/share/applications"
> +    ln -s ${desktopItem}/share/applications/* "$out/share/applications"

Fixed it. Honestly, I didn't know copyDesktopItems was a thing, I would have used it from the start. Thanks for pointing this out.
