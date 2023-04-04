From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Tue, 04 Apr 2023 12:19:44 +0000
Message-ID: <224457.c1495875723@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1495875723
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Haskell**: https://github.com/NixOS/cabal2nix/pull/597 (and follow up support for `CABAL_DIR`) should be merged, released and propagate to nixpkgs. Can be backported in a pinch though.

*  [x] `haskell.packages.ghc96.haskell-language-server` should work on release. I believe this is already done on `haskell-updates`.
*  [x] As I understand it, there is [some mess](https://github.com/NixOS/nixpkgs/pull/223827#issuecomment-1493428275) regarding cachix 1.4 at the moment. @roberth and @domenkozar seem to be working on it already. If a solution doesn't present itself, it may be prudent to downgrade to cachix 1.3 to begin with. Since cachix falls under the online service exception, breaking changes can later be backported.
* [x] We should make [interaction with stack's official bindists](https://github.com/NixOS/nixpkgs/issues/223390) work more smoothly. @cdepillabout will look into it.
* [ ] Get https://github.com/NixOS/nixpkgs/pull/224542 or an equivalent change merged.

Things I want to advertise for is mainly someone looking into https://github.com/NixOS/nixpkgs/issues/208812, since I myself am unlikely to. Would be a shame if a fix doesn't present itself, as it'd be a regression from 22.11.
