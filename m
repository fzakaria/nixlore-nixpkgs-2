From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zynaddsubfx: no loaded instrument on upgrade.
Date: Thu, 28 Oct 2021 07:58:14 +0000
Message-ID: <143324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143324
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I upgraded Zynaddsubfx (latest unstable), and was surprised to discover the new amazing interface (whooa)... and that I had no more loaded instrument (empty bank).

I solved that problem by removing the user zynaddsubfx configuration and bank cache (I think the problem is the bank cache):

```
~$ rm .zynadd*
```

and indeed, once you reload zynaddsubfx, you can see that the instruments are back. Also, a new file `~/.zynaddsubfx-bank-cache.xml` is created, and the bank path is hardcoded, like:

```
...
bank="/nix/store/2y9g74xs09x960m66g6pbnxxgmwpzvjv-zynaddsubfx-3.0.5/share/zynaddsubfx/banks/the_mysterious_bank_4/"
...
```

I guess that in other distributions this path does not change when zynaddsubfx is updated, but with nix the bank path changes on upgrade, so the user needs to manually clear the cache on each upgrade.

I'm not sure what's the best way to solve this problem. I was thinking that the best solution may be to add a small wrapper around zynaddsubfx which clears the cache if it detects in `~/zynaddsubfx-bank-cache.xml` a path to another nix executable. The other possibility may be to use `/run/current-system/sw/share/zynaddsubfx/banks/` instead of the `/nix/` one, but it won't work outside of NixOs.

If these options are not working, at least it would be nice to document that bank cache should be cleared on upgrades.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade zynaddsubfx and potentially garbage collect the old version
2. Start zynaddsubfx: instruments may disapear


### Notify maintainers
@goibhniu
@kira-bruneau

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143324
