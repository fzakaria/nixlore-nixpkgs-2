From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/vmware-guest: refactor platform restriction
Date: Wed, 05 Oct 2022 17:00:53 +0000
Message-ID: <194621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194621
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR for #147650

Allow headless aarch64 guests.

It seems xf86inputvmmouse does not build on aarch64-linux, which is used only with graphical configurations (i.e., when headless is `false`).

###### Description of changes

This PR loosens the module assertion logic, allowing configuration like this to proceed: `isAarch64 && !cfg.headless`.

###### Things done

Untested!

I don't have an aarch64 VMWare host to test this. Hoping someone from the issue can try it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194621
base-commit: a6b35af6d345b626b73cc3e4723bb9c0fe0a8d75
