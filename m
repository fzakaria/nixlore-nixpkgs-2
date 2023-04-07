From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.8.3 -> 0.9.0
Date: Fri, 07 Apr 2023 14:18:16 +0000
Message-ID: <225152.c1500331794@nixpkgs.nixlore.dev>
In-Reply-To: <225152@nixpkgs.nixlore.dev>
References: <225152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225152#issuecomment-1500331794
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to run `nixpkgs-review pr 225152`. Indeed, it fails for some reason and I am not dropped in the _result shell_.
It seems that a few packages are broken.
For instance, [one test of `nvimpager`](https://github.com/lucc/nvimpager/blob/b909b4a6ed059ab2dcd5e1e1e4dc282c6b0de49f/test/helpers.lua#L44) fails:
```
❮ nix-build . -A nvimpager
this derivation will be built:
  /nix/store/9g519gl3flbf2qadis0dhf3lcxgjfvdy-nvimpager-0.11.0.drv
building '/nix/store/9g519gl3flbf2qadis0dhf3lcxgjfvdy-nvimpager-0.11.0.drv'...
unpacking sources
unpacking source archive /nix/store/lczpm66faxaygvgnwjm5wknpki5pan24-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
patching script interpreter paths in nvimpager
nvimpager: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0hx32wk55ml88jrb1qxwg5c5yazfm6gf-bash-5.2-p15/bin/bash"
build flags: SHELL=/nix/store/0hx32wk55ml88jrb1qxwg5c5yazfm6gf-bash-5.2-p15/bin/bash PREFIX=\$\(out\) nvimpager.configured nvimpager.1
sed 's#^RUNTIME=.*$#RUNTIME='"'/nix/store/mvhvkh41cpfq52j22cxf5kp7bf4w7ws9-nvimpager-0.11.0/share/nvimpager/runtime'"'#;s#version=.*$#version=0.11.0#' < nvimpager > nvimpager.configured
chmod +x nvimpager.configured
sed '1s/$/ "nvimpager 0.11.0"/' nvimpager.md | scdoc > nvimpager.1
running tests
Script started, output log file is 'typescript'.
●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●◼●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●
128 successes / 1 failure / 0 errors / 0 pending : 2.30485 seconds

Failure → test/nvimpager_spec.lua @ 241
pager mode starts up and quits correctly
./test/helpers.lua:44: command failed
Expected objects to be equal.
Passed in:
(string) '1
'
Expected:
(string) '0
'
Script done.
error: builder for '/nix/store/9g519gl3flbf2qadis0dhf3lcxgjfvdy-nvimpager-0.11.0.drv' failed with exit code 1;
       last 10 log lines:
       > pager mode starts up and quits correctly
       > ./test/helpers.lua:44: command failed
       > Expected objects to be equal.
       > Passed in:
       > (string) '1
       > '
       > Expected:
       > (string) '0
       > '
       > Script done.
       For full logs, run 'nix log /nix/store/9g519gl3flbf2qadis0dhf3lcxgjfvdy-nvimpager-0.11.0.drv'
```
