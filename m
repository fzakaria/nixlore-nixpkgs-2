From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer-bin: 2023.914.0 -> 2023.924.1
Date: Tue, 26 Sep 2023 14:51:34 +0000
Message-ID: <257401.c1735705092@nixpkgs.nixlore.dev>
In-Reply-To: <257401@nixpkgs.nixlore.dev>
References: <257401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257401#issuecomment-1735705092
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 257401` failed on aarch64-darwin:

```shell
$ nixpkgs-review pr 257401
error: hash mismatch in fixed-output derivation '/nix/store/lsphpc3q8n9jdcrrg94wxksgi014i0vc-source.drv':
         specified: sha256-4XpciZ+Wfp5aeeWvs1bILD+1pU+bsrrDfzjt0/rEEH0=
            got:    sha256-ZCTKVad1XArHxTa9nZfrSf6xFd0TNwryw9v+Doehurg=
note: keeping build directory '/private/tmp/nix-build-source.drv-1'
error: 1 dependencies of derivation '/nix/store/dvczphwsra1vcriyxj60qyhly9h4dpbq-osu-lazer-bin-2023.924.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ii74qccayqj10m00jdsb8vcv0nakwsmi-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/257401

1 package failed to build:
osu-lazer-bin
```

Could you try reverting this commit and update again with `update-bin.sh`? `osu-lazer-bin` for darwin machines uses `fetchzip` so they're using [recursive hash](https://github.com/NixOS/nixpkgs/blob/ef8f77d411558688ffa2ec7a11671139f50a7913/pkgs/games/osu-lazer/update-bin.sh#L32C1-L33C1).
