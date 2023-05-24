From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Wed, 24 May 2023 09:48:39 +0000
Message-ID: <221861.rc1203815244@nixpkgs.nixlore.dev>
In-Reply-To: <221861.patch.43957dc1501d@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.patch.43957dc1501d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1203815244
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -54,10 +55,20 @@ python3Packages.buildPythonApplication rec {
> [...]
> +        hdf5 imagemagick libcaca llvm jdk mono ocaml odt2txt openssh
> +        poppler_utils procyon qemu R tcpdump wabt radare2 xmlbeans
> +      ]
> +      ++ (with python3Packages; [ androguard binwalk h5py pdfminer-six ])
> +      # oggvideotools is broken on Darwin, please put it back when it will be fixed?
> +      ++ lib.optionals stdenv.isLinux [ abootimg cbfstool colord ubootTools python3Packages.guestfs oggvideotools ]
> +      # This doesn't work on aarch64-darwin
> +      ++ lib.optionals (stdenv.isx86_64 || stdenv.isLinux) [ gnumeric ]

Unless it does something specifically to only work on aarch64 on Linux, this doesn't mean it should be disabled for all non-Linux OSes on aarch64:

```suggestion
      ++ lib.optionals (stdenv.hostPlatform.system != "aarch64-darwin") [ gnumeric ]
```
