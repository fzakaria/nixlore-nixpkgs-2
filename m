From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: heisenbridge, mautrix-telegram don't build after staging-next merge
Date: Thu, 28 Jul 2022 22:52:15 +0000
Message-ID: <183515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183515
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build https://github.com/nixos/nixpkgs/archive/master.tar.gz -A heisenbridge`

`nix-build https://github.com/nixos/nixpkgs/archive/master.tar.gz -A mautrix-telegram`

currently fail because dependencies (mautrix and asyncpg) were upgraded and now don't match the version requirements.

This has been a problem many times in the past.

I know the python maintainers are working hard to keep everything updated, but it also gives a very bad user experience (broken master, slowly updating channels) when packages are broken because of regular (automated?) python updates.

There clearly needs to be better tooling that allows "fearless updates" without breaking packages with version constraint mismatches.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183515
