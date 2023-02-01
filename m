From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: add multiple versions
Date: Wed, 01 Feb 2023 17:50:56 +0000
Message-ID: <214026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214026
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #213943

This PR is a start offering some structure to having multiple versions.
Listing all versions we have available *right now*. Newer versions require further work.
I'm trying to keep things simple here. (so no fancy abstraction, DRY, etc)

- k3s (k3s_1_26)
  - k3s_1_24 (1.24.4+k3s1) (1.24.10+k3s1 is available at upstream.)
  - k3s_1_25 (1.25.3+k3s1) (1.25.6+k3s1 is available at upstream.)
  - k3s_1_26 (1.26.1+k3s1) (in sync with upstream)

NixOS tests and update script are disabled in legacy versions.

k3s_1_26 is now rolling. Update script and tests are working just as were before. (No changes for latest!)

Patches are duplicated on purpose for when time is due directory can be deleted and nothing will be affected.

Due to priorities, I do **not** plan doing upgrades, back-ports, tests, update script for **previous releases**. But PRs are welcomed. And would be better someone with genuine interest in this to step up. Hopefully, as we move forward, we can get these things to a better state.

I might improve latest update script to automatically add new major versions in a new folder and pin previous version.

So basically what we have here, is exactly what we had before (latest rolling versions), plus previous releases we had. No changes. (I did copy and paste from history. Changed just a few minor issues that were patched, like cross compilation patch.)

---

This PR is awaiting review from maintainers: @euank @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214026
base-commit: 13088e285ef77bc657d627934880238f15e2f7a4
