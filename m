From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] linuxManualConfig: revert #221707
Date: Tue, 25 Jul 2023 21:54:55 +0000
Message-ID: <245449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245449
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR reverts #221707, which broke: kernel builds on all flavors of PowerPC, kernel builds on all flavors of MIPS, the [`isModular` parameter](https://github.com/NixOS/nixpkgs/pull/244447), and the [`buildDTBs` parameter](https://github.com/NixOS/nixpkgs/pull/244447).

That PR caused our `linuxManualConfig` expression to perform its builds from source code unpacked into `/nix/store` rather than unpacked in `$NIX_BUILD_TOP` like the standard builder and nearly all other packages do.  I believe this was an unwise decision: it generally isn't safe to assume that software won't write the path to parts of its source code into its binaries.  Strippable debug symbols are only one specific case of this problem; there are plenty of others.  This is why the nixpkgs standard builder builds in a temporary directory (and why the sandbox ensures that the name of that directory is exactly the same for every build).  All modern distros use sandboxes (in part) to solve this reproducibility obstacle.

Unfortunately #221707 was followed very quickly (two weeks) by #222426, which moved an enormous chunk of code from one file to another.  Because of this, it's impossible to cleanly revert anything earlier than that.  Therefore, I have unfortunately had to revert all changes to `pkgs/os-specific/linux/kernel/{manual-config,generic}.nix` since #221707.  Fortunately at this point most of them are either treewides or attempts to deal with the fallout of #221707.  I don't know how much longer that will be the case, which is why I wanted to open this PR while it's still possible.

I contacted @alyssais on IRC to ask if she had plans to address the breakage.  She said that she is taking some time off from Nixpkgs.  In light of that I think it's best if she resubmits these changes when she has more time to discuss and analyze their impact.

Please don't squash the history; it's important to be able to see how I created this commit series.  After this PR merges I will try to cherry-pick as many of the changes as I can, but I'd like this to be a clean rollback to a known-good state so that if any of my cherry-pick attempts cause breakage they can be reverted independently of this PR.

Closes #240765
Closes #224694
Closes #244438
Closes #225756


###### Things done

- Built
  - [x] `pkgsCross.powernv.linux` on `x86_64-linux`
  - [x] `pkgsCross.mips64el-linux-gnuabi64.linux` on `x86_64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245449
base-commit: 5c53841e581d021520e7a2dad391becb1012a868
