From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.dbus-next fails to build
Date: Sun, 23 Oct 2022 21:24:30 +0000
Message-ID: <197408.c1288204476@nixpkgs.nixlore.dev>
In-Reply-To: <197408@nixpkgs.nixlore.dev>
References: <197408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197408#issuecomment-1288204476
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into the same problem when updating my system flake.
For bisecting purposes, nixpkgs 61a8739e25aff217d3c706f376187398d10cd39c was my previous (working) configuration.

EDIT: bisection in progress, have to do some large builds now:
```
$ git bisect log
git bisect start
# status: waiting for both good and bad commits
# bad: [86ad681303d9bc567cca762b239f3fde0b951d64] Merge pull request #194195 from r-ryantm/auto-update/gnuplot
git bisect bad 86ad681303d9bc567cca762b239f3fde0b951d64
# status: waiting for good commit(s), bad commit known
# good: [61a8739e25aff217d3c706f376187398d10cd39c] Merge pull request #195676 from K900/oracle-fixes
git bisect good 61a8739e25aff217d3c706f376187398d10cd39c
# good: [ba90bab628277d977d3a381e91d4ce0af4ea4f91] Merge pull request #196781 from 9999years/fix-ormolu-fourmolu-darwin-aarch64
git bisect good ba90bab628277d977d3a381e91d4ce0af4ea4f91
# bad: [c43416535429396cc99bccf16e7fbe4c0adea4cf] Merge master into staging-next
git bisect bad c43416535429396cc99bccf16e7fbe4c0adea4cf
# bad: [62bcf0ac6285e98583d42b41649bd3d1aaab6896] Merge staging-next into staging
git bisect bad 62bcf0ac6285e98583d42b41649bd3d1aaab6896
# good: [448bb9bbaecd27e90e3a20b761736db25c939e87] vimUtils.buildVimPlugin: prevent building twice
git bisect good 448bb9bbaecd27e90e3a20b761736db25c939e87
```
