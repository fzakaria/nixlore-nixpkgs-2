From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Fri, 01 Oct 2021 09:21:25 +0000
Message-ID: <131353.c932066366@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-932066366
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just bumped my nixpkgs past a commit that started wrapping `byobu-launch` with
```
#! /nix/store/<hash>-bash-4.4-p23/bin/bash -e
export BYOBU_PATH='/nix/store/<hash>-vim-8.2.2567/bin:/nix/store/<hash>-bc-1.07.1/bin'
export BYOBU_PYTHON='/nix/store/<hash>-python3-3.8.11-env/bin/python'
exec -a "byobu-launch" "/nix/store/<hash>-byobu-5.133/bin/.byobu-launch"  "$@"
```
`byobu-enable` will then write the following into my `.profile`:
```
_byobu_sourced=1 . /nix/store/jcln0nyahf9ninkvxsxdfbz9vqwipdy7-byobu-5.133/bin/byobu-launch 2>/dev/null || true
```
When I then try to `ssh` into this machine, the `ssh` session instantly quits.

When I change my `.profile` to source `.byobu-launch` instead of `byobu-launch` everything works fine again.

I'm guessing since `byobu-launch` is meant to be sourced the wrapping with an extra script breaks it. I think we need to remove the wrapping from (at least!) `byobu-launch`.
