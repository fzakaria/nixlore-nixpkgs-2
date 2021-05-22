From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eid-mw: 4.4.27 -> 5.0.21
Date: Sat, 22 May 2021 10:59:00 +0000
Message-ID: <122247.rc637389080@nixpkgs.nixlore.dev>
In-Reply-To: <122247.rc637385916@nixpkgs.nixlore.dev>
References: <122247@nixpkgs.nixlore.dev> <122247.rc637385916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122247#discussion_r637389080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/eid-mw/default.nix b/pkgs/tools/security/eid-mw/default.nix
> @@ -27,30 +40,30 @@ stdenv.mkDerivation rec {
>      export SSL_PREFIX=$(realpath openssl)
>      substituteInPlace plugins_tools/eid-viewer/Makefile.in \
>        --replace "c_rehash" "openssl rehash"
> -    '';
> +  '';
> +  # pinentry uses hardcoded `/usr/bin/pinentry`, so use the built-in (uglier) dialogs for pinentry.

You can probably replace it with substituteInPlace to get the not ugly dialog.
