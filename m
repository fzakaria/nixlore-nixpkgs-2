From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers/scripts/haskell: fix regenerate-transitive-broken
Date: Sat, 24 Dec 2022 10:11:22 +0000
Message-ID: <207540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207540
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not related to the current haskell updates, just something I ran into. EDIT: forgot to change the branch name lol

- use `restrict-eval` so that we're not affected by the user's environment
- use jq instead of the horrible echo+sed hack

The second point also fixes the indentation before each line to be two spaces instead of one, so I set it back to one space to avoid a diff.

Alternatively we could use `nix --experimental-features nix-command eval --raw` without jq.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207540
base-commit: 24d2eef2acc57b842ef8e42abcdda02edbfb7f26
