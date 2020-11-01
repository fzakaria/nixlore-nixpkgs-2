From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: make reproducible
Date: Sun, 01 Nov 2020 20:24:53 +0000
Message-ID: <102156.c720146190@nixpkgs.nixlore.dev>
In-Reply-To: <102156@nixpkgs.nixlore.dev>
References: <102156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102156#issuecomment-720146190
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken the build, according to my bisect:
```
git bisect bad
8f2be9ac36081fd1e9b2395e1662a5189bf917fb is the first bad commit
commit 8f2be9ac36081fd1e9b2395e1662a5189bf917fb
Author: zimbatm <zimbatm@zimbatm.com>
Date:   Sat Oct 31 21:17:26 2020 +0100

    nss: make reproducible (#102156)
    
    According to
    https://hg.mozilla.org/projects/nss/file/c1fad130dce2081a5d6ce9f539c72d999f59afce/build.sh#l129
    the FIPS mode is not enabled by default. Yet we generate the .chk files
    that are only meant to be used for that mode. I have a sense that those
    have been cargo-culted around.
    
    Adding FIPS is still possible but you have to explictily build the lib
    with `pkgs.nss.override { enableFIPS = true; }`
    
    More info on what FIPS is:
    https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/NSS_Tech_Notes/nss_tech_note6
    
    Other distros wrangling with the same issue:
    https://bugzilla.opensuse.org/show_bug.cgi?id=1081723

 pkgs/development/libraries/nss/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

git bisect start
# bad: [b7ef4d7ddaf553b06329bfebd056f4765ff2de27] Merge pull request #102359 from mweinelt/openldap
git bisect bad b7ef4d7ddaf553b06329bfebd056f4765ff2de27
# good: [26d3fbf21563c52f124551eb60dec5ea17ade8fa] Merge pull request #102310 from r-ryantm/auto-update/git-gone
git bisect good 26d3fbf21563c52f124551eb60dec5ea17ade8fa
# good: [06929e3f286118783e59fbf7e8ac71124f5048b7] gnome3.gpaste: 3.36.3 → 3.38.2
git bisect good 06929e3f286118783e59fbf7e8ac71124f5048b7
# good: [6456e24d570728bc81fa8b070c5e34f83c7425f0] systemd: nixpkgs-fmt
git bisect good 6456e24d570728bc81fa8b070c5e34f83c7425f0
# bad: [b9222f51583f0553229d37ad0aeee1f7822ef656] python3Packages.hidapi: 0.9.0.post3 -> 0.10.0
git bisect bad b9222f51583f0553229d37ad0aeee1f7822ef656
# good: [dfe9e0e4584de3392311947053100898aea92cab] pango: build with libthai
git bisect good dfe9e0e4584de3392311947053100898aea92cab
# good: [7a8d5dc8a676a528186ea0f2ece97e832d784562] Merge master into staging-next
git bisect good 7a8d5dc8a676a528186ea0f2ece97e832d784562
# bad: [b57adad0851ee7171676cfc168518fa23418d265] Merge pull request #101673 from r-ryantm/auto-update/libndctl
git bisect bad b57adad0851ee7171676cfc168518fa23418d265
# bad: [6cc483b6c23821158c0f9310b6f5bacd9d3bfa58] autogen: make reproducible (#102280)
git bisect bad 6cc483b6c23821158c0f9310b6f5bacd9d3bfa58
# bad: [c409f694807e8cd16db8e2affb630073c1aadc48] pythonPackages.pip: make reproducible (#102222)
git bisect bad c409f694807e8cd16db8e2affb630073c1aadc48
# bad: [8f2be9ac36081fd1e9b2395e1662a5189bf917fb] nss: make reproducible (#102156)
git bisect bad 8f2be9ac36081fd1e9b2395e1662a5189bf917fb
# first bad commit: [8f2be9ac36081fd1e9b2395e1662a5189bf917fb] nss: make reproducible (#102156)
```
I did a `nix-build -A nss` to bisect this.
