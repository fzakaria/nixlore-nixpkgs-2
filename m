From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Thu, 07 Apr 2022 21:10:30 +0000
Message-ID: <167016.c1092202752@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1092202752
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/225 - the rebuld with cuda 11.5 - has finished.
I'm still unsure what's wrong with `torchvision` 🤔

~~...maybe a hotfix could be to set this environment variable: https://github.com/pytorch/pytorch/blob/8bf8b64b540f53fd78eaaa643605bf6759effbb8/torch/utils/cpp_extension.py#L1654
But it's better we figure out what exactly we've broken~~ EDIT: that variable seems to be being set in `preBuild`, but to an empty list. That list must be coming from the pytorch expression

EDIT2:
```nix
let
  cfg = { config.allowUnfree = true; config.cudaSupport = true; };
  stable = import <nixpkgs> cfg;
  master = import ./. cfg;
in {
  stableList = stable.python3Packages.pytorch.cudaArchList;
  masterList = master.python3Packages.pytorch.cudaArchList;
}
```
```bash
nix-repl> archlists.masterList
[ ]

nix-repl> archlists.stableList
[ "3.5" "5.0" "5.2" "6.0" "6.1" "7.0" "7.0+PTX" "7.5" "7.5+PTX" ]
```
