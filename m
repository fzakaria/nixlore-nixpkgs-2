From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/top-level: fix cross
Date: Mon, 13 Sep 2021 10:51:48 +0000
Message-ID: <137637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137637
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling, we can't run the runtime shell to check syntax if it's e.g. for a different architecture.  We have two options here. We can disable syntax checking when cross compiling, but that risks letting errors through.  Or, we can do what I've done here, and change the syntax check to use stdenv's shell instead of the runtime shell. This requires the stdenv shell and runtime shell to be broadly compatible, but I think that's so ingrained in Nixpkgs anyway that it's fine.  And this way we avoid conditionals that check for cross.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137637
base-commit: d1139de938d16fd52dbddf1a3a112d9a08e2d4dd
