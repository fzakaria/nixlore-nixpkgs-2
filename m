From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: Change how auto-generated swap files are detected
Date: Sat, 24 Oct 2020 05:12:25 +0000
Message-ID: <101529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101529
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`nixos-generate-config.pl` currently does not have enough information to intelligently decide which swap devices should be automatically configured and which should not. The current logic is fairly basic, and results in edge cases: https://github.com/NixOS/nixpkgs/issues/86353

This patch makes NixOS record at rebuild time which swap devices were manually configured, so the script doesn't have to guess later.

-----

Looking for feedback. This patch does work, but is it the best solution to the problem? Can anyone think of a better one?

The /etc/* file is just a placeholder. The file probably belongs somewhere else.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101529
base-commit: ce89dd6819805b5dfdcbdadb1b896680af7e30b6
