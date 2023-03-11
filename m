From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: clean up the eval-config interface
Date: Sat, 11 Mar 2023 22:01:28 +0000
Message-ID: <220743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220743
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem: the NixOS eval-config has been undergoing a long-lasting
transformation from away from specifying function inputs towards
having all possible setting self-contained within the module system.
As a result, the interface of eval-config has confused a many nixos
users. "Should I set lib here? What's the impact if I do?" - "What
happens if I set pkgs here? I also can set it self-contained in the
module system. What's the difference?"

Solution: In order to dial back on this confusion, mark the excess
interfaces as clearly deprecated for another very long time.
This gives clarity to users how the module system is supposed to be
configured and in 5-10 years, we'll eventually be able to pay off
this techincal debt and remove the interface and more closely
align with lib.evalModules.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220743
base-commit: 518496b87f49f6923add1e5c993d34c407aba5ac
