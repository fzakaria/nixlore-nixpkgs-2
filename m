From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.pop-shell: fix executables
Date: Wed, 09 Feb 2022 08:29:50 +0000
Message-ID: <158724.rc802387545@nixpkgs.nixlore.dev>
In-Reply-To: <158724.patch.d6209cb7ab69@nixpkgs.nixlore.dev>
References: <158724@nixpkgs.nixlore.dev> <158724.patch.d6209cb7ab69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158724#discussion_r802387545
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pop-shell/default.nix b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
> @@ -26,6 +26,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  postPatch = ''
> +    for file in */main.js; do
> +      substituteInPlace $file --replace "gjs" "${gjs}/bin/gjs"
> +    done
> +  '';
> +
> +  preFixup = ''

nice, that should solve it ;) :+1:
