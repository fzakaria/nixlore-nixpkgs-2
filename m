From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobodeluxe: fix game being stuck in the pause state
Date: Mon, 17 Apr 2023 09:46:39 +0000
Message-ID: <226299.rc1168442977@nixpkgs.nixlore.dev>
In-Reply-To: <226299.rc1168424120@nixpkgs.nixlore.dev>
References: <226299@nixpkgs.nixlore.dev> <226299.rc1168424120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226299#discussion_r1168442977
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kobodeluxe/default.nix b/pkgs/games/kobodeluxe/default.nix
> @@ -9,11 +9,22 @@ stdenv.mkDerivation rec {
> [...]
>    prePatch = ''
>      sed -e 's/char \*tok/const char \*tok/' -i graphics/window.cpp
>    '';
>  
> +  preConfigure = ''
> +    substituteInPlace ./configure --replace "CONFIGDIR='HOME>>'" "CONFIGDIR='HOME>>/.config/${pname}/'";
> +  '';
> +

Yes, I but using a XDG dir for the configuration is nicer than dumping the files in ~/ 
The scores directory is separate from the config directory.
