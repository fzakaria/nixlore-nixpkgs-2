From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-12-09
Date: Mon, 12 Dec 2022 08:50:10 +0000
Message-ID: <205270.c1346105777@nixpkgs.nixlore.dev>
In-Reply-To: <205270@nixpkgs.nixlore.dev>
References: <205270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205270#issuecomment-1346105777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have multiple mass regressions:
- [x] `python3Packages.aiohttp` started to fail three tests (I retried locally)
  https://hydra.nixos.org/build/201216920
  Perhaps the maintainer @dotlambda could have a look?
  It's weird that `python39Packages.aiohttp` seems still OK.
- [x] `python3Packages.websockets` look similar, also complaining about event loop
  https://hydra.nixos.org/build/201162004
  Maintainer: @fabaff
- [x] `llvm_14` on `aarch64-linux` fails many tests (repeatedly)
  https://hydra.nixos.org/build/201247102
  bisected to https://github.com/NixOS/nixpkgs/pull/201485
  and reverted for now
