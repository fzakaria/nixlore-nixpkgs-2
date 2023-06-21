From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfs-ganesha: 5.5-> 5.5.1, fix rpath
Date: Wed, 21 Jun 2023 02:36:53 +0000
Message-ID: <238379.rc1236212233@nixpkgs.nixlore.dev>
In-Reply-To: <238379.rc1233261271@nixpkgs.nixlore.dev>
References: <238379@nixpkgs.nixlore.dev> <238379.rc1233261271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238379#discussion_r1236212233
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfs-ganesha/default.nix b/pkgs/servers/nfs-ganesha/default.nix
> @@ -42,6 +42,10 @@ stdenv.mkDerivation rec {
>      nfs-utils
>    ];
>  
> +  postFixup = ''
> +    patchelf --add-rpath $out/lib $out/bin/ganesha.nfsd

You may try grepping for `RPATH` in the cmake files to see if any relevant options are set.
