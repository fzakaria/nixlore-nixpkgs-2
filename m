From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages: follow up track/clean/fix broken packages after switch to 12.x and 14.x in #89184
Date: Sat, 30 May 2020 08:05:01 +0000
Message-ID: <89205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89205
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following packages were found to be broken (in the sense of not building at all) with `nodejs-10_x` before change already:

- [ ] `coc-imselect` /cc @eyJhb 
- [ ] `fast-cli-1.x` /cc @svanderburg 
- [ ] `git-ssb` /cc @patrl @matthewbauer 
- [x] `pulp` /cc @Mic92 -> fixed #89210
- [x] `insect` /cc @lilyball -> fixed #89210
- [ ] `node-red` 
- [ ] `node-inspector`
- [x] `stf` /cc @jollheef -> remove 
- [x] `ssb-server` /cc @FRidh -> remove

\
Following packages were found to be broken (not building) after the switch in `nodePackages` (that is with `nodejs-12_x`):

- [x] `dat` /cc @mmahut, build fails on `node-gyp-build` for `utp-native` -> update to `dat@next`

\
Following packages were found to be broken (not building) after the switch in `nodePackages_latest` (that is with `nodejs-14_x`):

- [x] `dnschain` /cc @rnhmjoj [dnschain](https://github.com/okTurtles/dnschain) received last code commit 5 years ago, a dependency [hiredis](https://github.com/redis/hiredis-node) (that breaks the build) is archived and won't get any updates. -> remove (incl. nixos module)

\
This issue is here to track and inform maintainers/adders of the packages about the broken state and decide about removing or fixing the broken packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89205
