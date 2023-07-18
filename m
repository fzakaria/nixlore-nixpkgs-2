From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 01:00:46 +0000
Message-ID: <235024.rc1266056456@nixpkgs.nixlore.dev>
In-Reply-To: <235024.patch.5ba94f862902@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.patch.5ba94f862902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266056456
X-GitHub-Login: samuela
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

hmm this seems kinda complicated. why not something like
```nix
preFixup = lib.optionalString (versionAtLeast version "10") ''
  patchelf $out/whatever/the/path/is/to/libnvrtc.so --add-needed libnvrtc-builtins.so
'' + lib.optionalString (versionAtLeast version "11") ''
  patchelf $out/lib64/libnvrtc.so --add-needed libnvrtc-builtins.so
''
```
