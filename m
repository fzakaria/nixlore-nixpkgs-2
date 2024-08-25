From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcgi: 0.10.8 -> 0.13.0
Date: Sun, 25 Aug 2024 19:20:38 +0000
Message-ID: <230577.rc1730415968@nixpkgs.nixlore.dev>
In-Reply-To: <230577.patch.4cbf1499d992@nixpkgs.nixlore.dev>
References: <230577@nixpkgs.nixlore.dev> <230577.patch.4cbf1499d992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230577#discussion_r1730415968
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/kcgi/default.nix b/pkgs/development/web/kcgi/default.nix
> @@ -1,32 +1,32 @@
> [...]
> +  nativeBuildInputs = [ pkg-config bmake ];
> +  buildInputs = [ zlib ] ++ lib.optionals stdenv.isLinux [ libbsd ] ;
>  
>    dontAddPrefix = true;
>  
>    installFlags = [ "DESTDIR=$(out)" ];
>  
>    meta = with lib; {

`with lib;` should be avoided, instead add it to every signle line below where it is needed
