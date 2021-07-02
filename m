From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: combine `dev` and `out` outputs of expat when building
Date: Fri, 02 Jul 2021 08:19:32 +0000
Message-ID: <128808.r697942374@nixpkgs.nixlore.dev>
In-Reply-To: <128808@nixpkgs.nixlore.dev>
References: <128808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128808#pullrequestreview-697942374
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Expat's packaging is what's broken here, not opencolorio. Fixing this for opencolorio will only work for this package, any other package that tries to use OOTB expat via its cmake files in the future will need to find & replicate this symlinkJoin hack!

Note that #127522 by itself builds fine locally & on Hydra, but broke when #124212 got introduced - which added the cmake files that opencolorio will check first:

![grafik](https://user-images.githubusercontent.com/23431373/124238553-0507e180-db19-11eb-9b1c-1fecb9fed4ae.png)

Eval 1681676: [expat 2.2.10](https://hydra.nixos.org/eval/1681676?filter=expat), [opencolorio 2.x builds on all platforms](https://hydra.nixos.org/eval/1681676?filter=opencolorio)
Next eval 1681745: [expat 2.4.1](https://hydra.nixos.org/eval/1681745?filter=expat), [opencolorio 2.x fails on all platforms](https://hydra.nixos.org/eval/1681745?filter=opencolorio)

I have a patch idea for expat that I'll make a PR against staging for if it ends up fixing opencolorio.
