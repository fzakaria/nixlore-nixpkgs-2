From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Wed, 19 Jul 2023 21:55:24 +0000
Message-ID: <235024.rc1268712469@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266056456@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266056456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1268712469
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -178,7 +178,7 @@ backendStdenv.mkDerivation rec {
>    ];
>  
>    preFixup = ''
> -    patchelf $out/lib64/libnvrtc.so --add-needed libnvrtc-builtins.so
> +    patchelf $(find "$out" -type l -name libnvrtc.so -execdir readlink -f {} \; | sort -u) --add-needed libnvrtc-builtins.so

Also consider using
```
while IFS= read ...; do
  ...
done < <(find ...)
```
instead of `$(find ...)`. This avoids spawning a sub-shell and should handle whitespaces correctly (although we don't expect any)
