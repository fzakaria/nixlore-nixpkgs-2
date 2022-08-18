From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbmc: init at 5.63.0
Date: Thu, 18 Aug 2022 00:23:57 +0000
Message-ID: <181597.c1218752202@nixpkgs.nixlore.dev>
In-Reply-To: <181597@nixpkgs.nixlore.dev>
References: <181597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181597#issuecomment-1218752202
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a non-executable `ls_parse.py` file in `$out/bin`:
> 
> ```shell
> [nix-shell:~/.cache/nixpkgs-review/pr-181597]$  ls -l results/cbmc/bin/
> total 50156
> -r-xr-xr-x 1 smancill admin 12042112 Dec 31  1969 cbmc
> -r-xr-xr-x 1 smancill admin  1539540 Dec 31  1969 crangler
> -r-xr-xr-x 1 smancill admin  7648224 Dec 31  1969 goto-analyzer
> -r-xr-xr-x 1 smancill admin  5338012 Dec 31  1969 goto-cc
> -r-xr-xr-x 1 smancill admin  6368960 Dec 31  1969 goto-diff
> lrwxr-xr-x 1 smancill admin        7 Dec 31  1969 goto-gcc -> goto-cc
> -r-xr-xr-x 1 smancill admin  3129860 Dec 31  1969 goto-harness
> -r-xr-xr-x 1 smancill admin 11280660 Dec 31  1969 goto-instrument
> lrwxr-xr-x 1 smancill admin        7 Dec 31  1969 goto-ld -> goto-cc
> -r--r--r-- 1 smancill admin    20854 Dec 31  1969 ls_parse.py
> -r-xr-xr-x 1 smancill admin  3969628 Dec 31  1969 symtab2gb
> ```

It is a runtime dependency of `goto-cc`:

https://github.com/diffblue/cbmc/blob/44273a34ba46ee691816026e18bffa7c997c8dd1/src/goto-cc/linker_script_merge.cpp#L711-L730

If we want to move `ls_parse.py` elsewhere, we can use `wrapProgram` or patch the code.
