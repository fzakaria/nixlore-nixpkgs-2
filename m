From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Mon, 21 Feb 2022 02:57:08 +0000
Message-ID: <148257.rc810745478@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc781622691@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc781622691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r810745478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
> @@ -29,15 +30,16 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> +  ] ++ optionals withLibsecret [ libsecret ];
>  
>    cmakeFlags = [
>      "-DWITH_VTE=OFF"
>      "-DWITH_TELEPATHY=OFF"
>      "-DWITH_AVAHI=OFF"
> +    "-DWITH_LIBSECRET=${if withLibsecret then "ON" else "OFF"}"

Yes, it would be nice if you could do it and then treewide replace occurences.
