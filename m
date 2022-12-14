From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode, vscodium: 1.73.1 -> 1.74.0
Date: Wed, 14 Dec 2022 01:10:05 +0000
Message-ID: <205080.c1350204209@nixpkgs.nixlore.dev>
In-Reply-To: <205080@nixpkgs.nixlore.dev>
References: <205080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205080#issuecomment-1350204209
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it there a regression? I think we don't pass `--extensions-dir <nix-store-path>` to vscode-fhs in the wrapper at all and it should be something sitting in `~/.vscode/extensions/extensions.json` and extensions in home dir still loads for me in vscode-fhs :thinking:
```
# bobby285271 @ inspiron in ~/nixpkgs on git:vscode o [9:00:53] 
$ cat $(nix-build -I nixpkgs=. -E 'with import <nixpkgs> { config = { allowUnfree = true; }; }; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ ]; }')/bin/code
#! /nix/store/nfgpn9av331q7zi1dl6d5qpir60y513s-bash-5.1-p16/bin/bash -e
exec "/nix/store/jjyyy1jdvg9id01mv4y43j76rnr34pii-vscode-1.74.0/bin/code"  --extensions-dir /nix/store/xx6c96p08c9xsq2p5q37msyg7wj4i741-vscode-extensions/share/vscode/extensions "$@" 

# bobby285271 @ inspiron in ~/nixpkgs on git:vscode o [9:01:13] 
$ cat $(nix-build -A vscode-fhs)/bin/code | tail
  --ro-bind-try $(/nix/store/h48pjfgsjl75bm7f3nxcdcrqjkqwns7m-coreutils-9.1/bin/readlink -m /etc/ca-certificates) /etc/ca-certificates
  --ro-bind-try $(/nix/store/h48pjfgsjl75bm7f3nxcdcrqjkqwns7m-coreutils-9.1/bin/readlink -m /etc/pki) /etc/pki
  "${ro_mounts[@]}"
  "${symlinks[@]}"
  "${auto_mounts[@]}"
  
  /nix/store/q75szbm4d0dc0w099inbjdq822rh74vi-code-init/bin/code-init "$@"
)
exec "${cmd[@]}"


# bobby285271 @ inspiron in ~/nixpkgs on git:vscode o [9:02:03] 
$ ls /nix/store/xx6c96p08c9xsq2p5q37msyg7wj4i741-vscode-extensions/share/vscode/extensions   
extensions.json
```
