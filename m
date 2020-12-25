From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: Fix swapped longkeyid/fingerprint
Date: Fri, 25 Dec 2020 22:38:30 +0000
Message-ID: <107602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107602
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When adding key information for my own GPG keys, I did a small check via `mapAttrs (_: a: a.keys) (filterAttrs (_: a: a ? keys) maintainers)` and quickly found this entry, which for some reason swapped the `longkeyid` and `fingerprint` attributes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107602
base-commit: e2a631ccfca4fc281b15ad4b3e32abbc92eb7092
