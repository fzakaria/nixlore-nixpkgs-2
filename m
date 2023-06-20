From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfs-ganesha: 5.5-> 5.5.1, fix rpath
Date: Tue, 20 Jun 2023 02:33:29 +0000
Message-ID: <238379.rc1234667858@nixpkgs.nixlore.dev>
In-Reply-To: <238379.rc1233261271@nixpkgs.nixlore.dev>
References: <238379@nixpkgs.nixlore.dev> <238379.rc1233261271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238379#discussion_r1234667858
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

Looks like it is cmake mangling the RPATH:
```
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/lgaapc69qiksccsbmvjn95q2fb5s8f12-nfs-ganesha-5.3/etc/ganesha/ganesha.conf
-- Installing: /nix/store/lgaapc69qiksccsbmvjn95q2fb5s8f12-nfs-ganesha-5.3/bin/ganesha.nfsd
-- Set runtime path of "/nix/store/lgaapc69qiksccsbmvjn95q2fb5s8f12-nfs-ganesha-5.3/bin/ganesha.nfsd" to ""
-- Installing: /nix/store/lgaapc69qiksccsbmvjn95q2fb5s8f12-nfs-ganesha-5.3/lib64/ganesha/libfsalnull.so
-- Set runtime path of "/nix/store/lgaapc69qiksccsbmvjn95q2fb5s8f12-nfs-ganesha-5.3/lib64/ganesha/libfsalnull.so" to ""
...
```
