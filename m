From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] electrs/update.sh: ensure tag is checked out
Date: Wed, 20 Oct 2021 20:13:22 +0000
Message-ID: <142413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142413
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
Cloning a tag-named branch introduced a supply chain attack vector, because branch and tag contents might differ.
Now the hashed worktree always corresponds to the tag that is GPG-verified.

#### Discussion
This was spotted by @SuperSandro2000 in https://github.com/NixOS/nixpkgs/pull/142155. Thanks a lot!

I prefer to keep the SRI hash format because the current nix version prints these when manually generating `cargoHash` by evaluating.
Would a tool driven update (like `ryantm/nixpkgs-update`) be able to run `update.sh` and update `cargoSha256` when switching to `base32`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142413
base-commit: 8b056e32cdd32feb2bed2a6b25800620e4305239
