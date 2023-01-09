From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/bootstrap-tools: move libstdc++ out of default library search path
Date: Mon, 09 Jan 2023 10:28:11 +0000
Message-ID: <209054.rc1064483924@nixpkgs.nixlore.dev>
In-Reply-To: <209054.patch.b470a6b21293@nixpkgs.nixlore.dev>
References: <209054@nixpkgs.nixlore.dev> <209054.patch.b470a6b21293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209054#discussion_r1064483924
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
> @@ -17,6 +17,15 @@ else
>     LD_BINARY=$out/lib/ld-*so.?
>  fi
>  
> +# path to version-specific libraries, like libstdc++.so
> +LIBSTDCXX_SO_DIR=$(echo $out/lib/gcc/*/*)

I checked that for all 16 of our existing `bootstrap-files` tarballs there is only one subdirectory under `lib/gcc`, and only one subdirectory beneath that (`unpack-bootstrap-tools.sh` is a huge pain because every time we touch it we have to rebuild the whole universe).
