From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfs-ganesha: 5.5-> 5.5.1, fix rpath
Date: Fri, 25 Aug 2023 15:02:44 +0000
Message-ID: <238379.rc1305781072@nixpkgs.nixlore.dev>
In-Reply-To: <238379.rc1233261271@nixpkgs.nixlore.dev>
References: <238379@nixpkgs.nixlore.dev> <238379.rc1233261271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238379#discussion_r1305781072
X-GitHub-Login: markuskowa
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

@NickCao There is no obvious rpath issue in the cmake files of the package. I still think that the above mentioned PR caused the problem. The cmake files are pretty vanilla and it should set the rpath automatically.

If no one can come up with another solution, I would suggest to use the proposed manual `patchelf` solution to get the package back into a working state.
