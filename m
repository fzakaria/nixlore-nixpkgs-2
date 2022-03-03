From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests: fix flaky cntr test
Date: Thu, 03 Mar 2022 06:10:11 +0000
Message-ID: <162582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162582
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The cntr test sometimes hangs until the 10-hour hydra limit – this is currently the sole thing stopping trunk-combined from advancing. 

###### Things done

This behaviour appears to be an edge-case related to the type of TTY in which the cntr command runs during test execution. We can work around this by running the command as a background job.

I additionally added a wait_for_open_port to fix nondeterministic test failures I observed after fixing the hanging issue.

!ofborg test cntr

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162582
base-commit: ea27b2243bfacde2ed3fa05efdcc2bc842995119
