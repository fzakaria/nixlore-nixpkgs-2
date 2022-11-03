From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manticore: init module
Date: Thu, 03 Nov 2022 17:02:42 +0000
Message-ID: <197193.rc1013184241@nixpkgs.nixlore.dev>
In-Reply-To: <197193@nixpkgs.nixlore.dev>
References: <197193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197193#discussion_r1013184241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -60,6 +60,11 @@ stdenv.mkDerivation rec {
>      "-DWITH_GALERA=0"
>    ];
>  
> +  postFixup = ''
> +    # Remove references to nix store in dist config file
> +    sed -i 's|/nix/store/.*/var|/var|' $out/etc/manticoresearch/manticore.conf

We can't fix this easily with a configure flag or similar?
