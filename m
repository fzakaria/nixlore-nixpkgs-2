From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Mon, 28 Aug 2023 20:41:58 +0000
Message-ID: <252012.rc1307931017@nixpkgs.nixlore.dev>
In-Reply-To: <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1307931017
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -7,6 +7,7 @@
>  , brotli, cairo, pixman, xorg, clisp, biber, woff2, xxHash

(commenting at random position so it can be marked resolved)

the binaries-test for upmendex now fails:
```
error: builder for '/nix/store/9f6nqbzlvlyq0ir1h078lylyj64bsc69-texlive-test-binaries.drv' failed with exit code 1;
       last 7 log lines:
       > failed 'upmendex --version' (exit code: 255)
       >   > warning: kpathsea: configuration file texmf.cnf not found in these directories: /nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/bin:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/bin/share/texmf-local/web2c:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/bin/share/texmf-dist/web2c:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/bin/share/texmf/web2c:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/bin/texmf-local/web2c:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/bin/texmf-dist/web2c:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/bin/texmf/web2c:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/share/texmf-local/web2c:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/share/texmf-dist/web2c:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/share/texmf/web2c:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/texmf-local/web2c:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/texmf-dist/web2c:/nix/store/h97bll48d5l126g9v575vsqck7ll7cca-texlive-core-big.bin-2022-uptex/texmf/web2c:/nix/texmf-local/web2c:/nix/store:/nix/store/share/texmf-local/web2c:/nix/store/share/texmf-dist/web2c:/nix/store/share/texmf/web2c:/nix/store/texmf-local/web2c:/nix/store/texmf-dist/web2c:/nix/store/texmf/web2c.
       >   > This is upmendex version 1.00 [ICU 73.2] (TeX Live 2022).
       >   > Scanning input file stdin....done (0 entries accepted, 0 rejected).
       >   > 0 entries accepted, 0 rejected.
       >   > Nothing written in output file.
       > tested 439 binaries: 17 ignored, 2 broken, 1 failed
       For full logs, run 'nix log /nix/store/9f6nqbzlvlyq0ir1h078lylyj64bsc69-texlive-test-binaries.drv'.
```
so it should probably be marked as „requires combined env“.
