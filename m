From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] haskellPackages: update stackage and hackage
Date: Thu, 21 Jul 2022 14:57:13 +0000
Message-ID: <182019.c1191589381@nixpkgs.nixlore.dev>
In-Reply-To: <182019@nixpkgs.nixlore.dev>
References: <182019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182019#issuecomment-1191589381
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Yes, since the build report is passing, we can merge this in.

Normally we just wait for the current person watching `haskell-updates` to merge it in (which is @maralorn), but sometimes other people do the merge if they particularly want something (and they first clear it with the maintainer on duty).

Would you be interested in trying to merge in? I just talked to @maralorn, and he is fine if you want to take a shot.

The general steps are specified in `HACKING.md`: https://github.com/NixOS/nixpkgs/blob/81fedf1c285c231bf2958dc4b3ecb00af2b5d01a/pkgs/development/haskell-modules/HACKING.md

In particular, https://github.com/NixOS/nixpkgs/blob/81fedf1c285c231bf2958dc4b3ecb00af2b5d01a/pkgs/development/haskell-modules/HACKING.md#script-for-merging-haskell-updates-and-opening-a-new-pr.

The tl;dr steps are:

1. Make sure there are no eval errors on the `haskell-updates` jobset on hydra.
2. `gh auth login`
3. Get hydra repor (`./maintainers/scripts/haskell/hydra-report.hs get-report`), mark newly broken Haskell packages (`./maintainers/scripts/haskell/mark-broken.sh --do-commit`), and push that commit.
4. Run a hydra eval to double check that no new eval errors have been generated.
5. Run `./maintainers/scripts/haskell/merge-and-open-pr.sh 182019` to merge this PR and open the next one.

(If you want to try a merge, you might want to ping @maralorn real quick either on here or on matrix just to make sure he's not attempting a merge at the same time.)
