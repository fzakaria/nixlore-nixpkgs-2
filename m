From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passky-desktop: 7.1.0 -> 8.1.1
Date: Thu, 05 Oct 2023 09:56:19 +0000
Message-ID: <207730.rc1347144563@nixpkgs.nixlore.dev>
In-Reply-To: <207730.rc1347144165@nixpkgs.nixlore.dev>
References: <207730@nixpkgs.nixlore.dev> <207730.rc1347144165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207730#discussion_r1347144563
X-GitHub-Login: pbsds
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

The problem with this approach is that it is not overridable
