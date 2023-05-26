From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Fri, 26 May 2023 08:48:15 +0000
Message-ID: <221861.rc1206444959@nixpkgs.nixlore.dev>
In-Reply-To: <221861.rc1203816325@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.rc1203816325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1206444959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -54,10 +55,20 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      [
> +        apksigcopier apksigner enjarify ffmpeg fpc ghc ghostscriptX giflib gnupg pdftk
> +        hdf5 imagemagick libcaca llvm jdk mono ocaml odt2txt openssh
> +        poppler_utils procyon qemu R tcpdump wabt radare2 xmlbeans
> +      ]
> +      ++ (with python3Packages; [ androguard binwalk h5py pdfminer-six ])
> +      # oggvideotools is broken on Darwin, please put it back when it will be fixed?
> +      ++ lib.optionals stdenv.isLinux [ abootimg cbfstool colord ubootTools python3Packages.guestfs oggvideotools ]

> I don't think it's a good idea to do it, see one of the resolved discussion on that with @davidak

We don't need to make it dependend on config.allowUnfree
