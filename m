From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Sat, 18 Mar 2023 19:30:44 +0000
Message-ID: <221861.rc1141115759@nixpkgs.nixlore.dev>
In-Reply-To: <221861.patch.43957dc1501d@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.patch.43957dc1501d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1141115759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -54,8 +55,9 @@ python3Packages.buildPythonApplication rec {
> [...]
>      ])
>      ++ lib.optionals stdenv.isLinux [ python3Packages.pyxattr python3Packages.rpm acl cdrkit dtc ]
> +    ++ lib.optionals (enableBloat && enableUnfree) [ apktool ]
>      ++ lib.optionals enableBloat ([
> -      abootimg apksigcopier apksigner apktool cbfstool colord enjarify ffmpeg fpc ghc ghostscriptX giflib gnupg gnumeric
> +      abootimg apksigcopier apksigner cbfstool colord enjarify ffmpeg fpc ghc ghostscriptX giflib gnupg gnumeric
>        hdf5 imagemagick libcaca llvm jdk mono ocaml odt2txt oggvideotools openssh pdftk poppler_utils procyon qemu R tcpdump ubootTools wabt radare2 xmlbeans
>      ] ++ (with python3Packages; [ androguard binwalk guestfs h5py pdfminer-six ]));

```suggestion
    ] ++ (with python3Packages; [ androguard binwalk guestfs h5py pdfminer-six ])
    ++ lib.optionals enableUnfree [ apktool ]);
```
