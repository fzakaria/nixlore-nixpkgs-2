From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Thu, 14 Oct 2021 15:15:37 +0000
Message-ID: <141400.c943457497@nixpkgs.nixlore.dev>
In-Reply-To: <141400@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#issuecomment-943457497
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eyes/time/hands can improve this situation. The 0.6.* series is pickier about external executables. resholve wants "lore" indicating the presence of exec behavior (provided by new component `binlore`), in which case resholve needs parsing rules to find arguments that'll be exec'd...

If anyone wants a first-hand sense of what ~picky looks like, you can try something like:
```nix
# this one will nag you for git
resholveScriptBin "resholved-script-bin" {
    inputs = [ ];
    interpreter = "${bash}/bin/bash";
  } ''
    git status
  ''
```
output
```console
[resholve context] : changing directory to /nix/store/4zma8jj0pw61dc40fws977ifm6f125d4-resholved-script-bin
[resholve context] RESHOLVE_LORE=/nix/store/hhm6c41s1f8lgi7cycpaj1ssn2g34khb-more-binlore
[resholve context] RESHOLVE_INPUTS=
[resholve context] RESHOLVE_INTERPRETER=/nix/store/jhjq3qc6ajac25h2kqrfzp6h62y8zslg-bash-4.4-p23/bin/bash
[resholve context] /nix/store/377dg0pa1wl2f62q6lvgcay1q7b2iddz-resholve-0.6.6/bin/resholve --overwrite bin/resholved-script-bin
  git status
  ^~~
/nix/store/4zma8jj0pw61dc40fws977ifm6f125d4-resholved-script-bin/bin/resholved-script-bin:3: Couldn't resolve command 'git'
error: builder for '/nix/store/vn9avqnzsws60ffndv8dymxbnzlavrf0-resholved-script-bin.drv' failed with exit code 3
```
```nix
/* 
this one will nag you because binlore flagged 'git' for exec 
but git hasn't been triaged yet
*/
resholveScriptBin "resholved-script-bin" {
    inputs = [ git ];
    interpreter = "${bash}/bin/bash";
  } ''
    git status
  ''
```
output
```console
[resholve context] : changing directory to /nix/store/9cnxh1mgppqayc95aghdd1643wb3k3l9-resholved-script-bin
[resholve context] RESHOLVE_LORE=/nix/store/rs98ww426yzzkmln4bfqrimn792b55nn-more-binlore
[resholve context] RESHOLVE_INPUTS=/nix/store/g7da36vi3b6ybqbld2jzlz2575mgamfq-git-2.31.1/bin
[resholve context] RESHOLVE_INTERPRETER=/nix/store/jhjq3qc6ajac25h2kqrfzp6h62y8zslg-bash-4.4-p23/bin/bash
[resholve context] /nix/store/377dg0pa1wl2f62q6lvgcay1q7b2iddz-resholve-0.6.6/bin/resholve --overwrite bin/resholved-script-bin
  git status
  ^~~
/nix/store/9cnxh1mgppqayc95aghdd1643wb3k3l9-resholved-script-bin/bin/resholved-script-bin:2: 'git' _might_ be able to execute its arguments, and I don't have any command-specific rules for figuring out if this specific invocation does or not. 
error: builder for '/nix/store/lz3qbrxxw58xgagbzh79x203yma9b2h2-resholved-script-bin.drv' failed with exit code 9
```
