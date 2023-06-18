From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfs-ganesha: 5.5-> 5.5.1, fix rpath
Date: Sun, 18 Jun 2023 11:39:10 +0000
Message-ID: <238379.rc1233261271@nixpkgs.nixlore.dev>
In-Reply-To: <238379.patch.d500f40c4f24@nixpkgs.nixlore.dev>
References: <238379@nixpkgs.nixlore.dev> <238379.patch.d500f40c4f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238379#discussion_r1233261271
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

@thefloweringash It appears that since https://github.com/NixOS/nixpkgs/pull/162447 the binary does not contain its `lib` directory anymore in the `rpath`. As a result the binary is broken. Do you know a better method to fix this than calling `patchelf` manually (as I am doing right now)?
