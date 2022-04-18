From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gh: Avoid absoloute executable paths in gitconfig
Date: Mon, 18 Apr 2022 02:52:32 +0000
Message-ID: <169154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169154
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gh auth login` may install credential helpers using absoloute store
paths (see cli/cli@98f1f5ec0d570a1b89cfe249cc6fff37dc6d7ab1 introducing
this behaviour).

Replace the path with "gh" to rely on `PATH` lookup instead and thus
keep working across `gh` nix updates.

Fixes #169115.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169154
base-commit: b6f5bf2cf0393193529b717772684216407b9896
