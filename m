From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unpack-bootstrap-tools.sh: use patchelf to undo nuke-refs and nothing else
Date: Mon, 18 Apr 2022 08:41:33 +0000
Message-ID: <161925.rc851978057@nixpkgs.nixlore.dev>
In-Reply-To: <161925.rc851718248@nixpkgs.nixlore.dev>
References: <161925@nixpkgs.nixlore.dev> <161925.rc851718248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161925#discussion_r851978057
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
> @@ -21,18 +21,29 @@ fi
> [...]
>  
> -for i in $out/lib/librt-*.so $out/lib/libpcre*; do
> +for i in $out/lib/lib*.so*; do
>      if [ -L "$i" ]; then continue; fi
> +    # do not --set-rpath libgcc_s.so.1, because doing so will
> +    # contaminate stdenv with forbidden references to bootstrap-tools
> +    if [ "x$i" == "x$out/lib/libgcc_s.so.1" ]; then continue; fi
> +    # do not --set-rpath if the library had no RPATH in the first place

Thanks, I will update this in the morning.
