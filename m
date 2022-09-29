From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: use installed package files as default for `--web`
Date: Thu, 29 Sep 2022 01:36:36 +0000
Message-ID: <188897.rc982988140@nixpkgs.nixlore.dev>
In-Reply-To: <188897.patch.1dafc2cd56f9@nixpkgs.nixlore.dev>
References: <188897@nixpkgs.nixlore.dev> <188897.patch.1dafc2cd56f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188897#discussion_r982988140
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/novnc/default.nix b/pkgs/applications/networking/novnc/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-Z+bks7kcwj+Z3uf/t0u25DnGOM60QhSH6uuoIi59jqU=";
>    };
>  
> +  patches = [ ./fix-paths.patch ];
> +
> +  postPatch = ''
> +    sed -i 's|@out@|'"''${out}/share/webapps/novnc"'|g' utils/novnc_proxy

There are better forms for doing this. Given that you introduced `@vars@`, you can use `substituteAll`, a Nixpkgs function that does exactly this.

https://github.com/NixOS/nixpkgs/blob/417b476db7d319b4c981e2e1feb399b05bcd4ea7/pkgs/build-support/substitute/substitute-all.nix#L5
