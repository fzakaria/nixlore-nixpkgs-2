From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: fixup opencl support
Date: Mon, 10 May 2021 23:16:05 +0000
Message-ID: <121961.rc629741433@nixpkgs.nixlore.dev>
In-Reply-To: <121961.rc629735852@nixpkgs.nixlore.dev>
References: <121961@nixpkgs.nixlore.dev> <121961.rc629735852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121961#discussion_r629741433
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashcat/default.nix b/pkgs/tools/security/hashcat/default.nix
> @@ -28,7 +28,9 @@ stdenv.mkDerivation rec {
>  
>    preFixup = ''
>      for f in $out/share/hashcat/OpenCL/*.cl; do
> +      # Rewrite files to be included for compilation at runtime for opencl offload
>        sed "s|#include \"\(.*\)\"|#include \"$out/share/hashcat/OpenCL/\1\"|g" -i "$f"
> +      sed "s|#define COMPARE_\([SM]\) \"\(.*\.cl\)\"|#define COMPARE_\1 \"$out/share/hashcat/OpenCL/\2\"|g" -i "$f"

There is quite a lot of files involved, looking at the source, I'm not sure a patch is any easier. That would carry a whole lot more noise than a one line sed.

See:
https://github.com/hashcat/hashcat/tree/master/OpenCL
https://github.com/hashcat/hashcat/search?q=COMPARE_S
