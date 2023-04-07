From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cc-wrapper: deunify clang/gcc treatment of -isystem
Date: Fri, 07 Apr 2023 20:59:03 +0000
Message-ID: <225220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225220
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Problem

[Failures](https://hydra.nixos.org/build/215195834) [reported](https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500028913) among packages which use gfortran:

#### Methodology

1. Add `-v` to `NIX_CFLAGS_COMPILE`
2. Run builds of `python3Packages.scipy` with and without [#209870](https://github.com/NixOS/nixpkgs/pull/209870) reverted
3. Run `nuke-refs` on the resulting logs
4. Run `wdiff -n | colordiff` on the nuked logs

#### Diagnosis

![you-can-run-but-you-cant-hide](https://user-images.githubusercontent.com/54836058/230703628-cbb4b910-b357-4e09-bc3d-05490c3a8c58.png)

#### The fix
```
commit 77239eb5b09e5f0c507887524557b987a5508e50
Author: Adam Joseph <adam@westernsemico.com>
Date:   Fri Apr 7 21:44:28 2023 -0700

    In https://github.com/NixOS/nixpkgs/pull/209870 I tried to unify the
    treatment of clang and gcc in cc-wrapper as much as possible.
    However it appears that I went too far.

    Clang requires -isystem flags in order to be able to find gcc's
    libstdc++.  Gcc does not need these flags.  If they are added,
    gfortran will get confused:

      https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500550903

    This commit deunifies the chunk of code that adds the -isystem
    flags, and explains why this chunk applies only to clang.
```
#### Validation

I hacked in this PR's fix to `scipy` (only) using `wrapCCWith` and `scipy` built correctly.  Currently verifying a global rebuild with this PR, but it won't finish until after I go to sleep.

@vcunat, if the situation is urgent we can send the `wrapCCWith`-hacked version to `staging-next`.  Otherwise the fix has to wait for this PR's global rebuild :frowning_face:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225220
base-commit: 116d2af31297097dcf1d2e7a8f6909e042870248
