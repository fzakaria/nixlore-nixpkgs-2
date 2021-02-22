From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: Fix OpenCL support for ROCm
Date: Mon, 22 Feb 2021 16:57:10 +0000
Message-ID: <113968.rc580414338@nixpkgs.nixlore.dev>
In-Reply-To: <113968.patch.c1d56239b8fb@nixpkgs.nixlore.dev>
References: <113968@nixpkgs.nixlore.dev> <113968.patch.c1d56239b8fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113968#discussion_r580414338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashcat/default.nix b/pkgs/tools/security/hashcat/default.nix
> @@ -26,6 +26,12 @@ stdenv.mkDerivation rec {
>      "USE_SYSTEM_XXHASH=1"
>    ];
>  
> +  preFixup = ''
> +    for f in $out/share/hashcat/OpenCL/*.cl; do
> +      sed "s|#include \"\(.*\)\"|#include \"$out/share/hashcat/OpenCL/\1\"|g" -i "$f"

A comment what this regex does would be nice.
