From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Thu, 09 Mar 2023 09:43:51 +0000
Message-ID: <220310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Because `qt-5` uses `lib.newScope` rather than `lib.newScopeWithSplicing`, the splicing mechanism for cross compilation does not appear to work correctly.

Rather than risk breakage on native compiles, let's just choose the `buildPackages` version manually for `perl` and the host `cc` (which is needed for `qmake`).  This commit does that by adding them to `nativeBuildInputs` in `qtModule.nix` and `modules/qtbase.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220310
base-commit: 564e20e62dc9fcf1af8a8eb7ddbcb62592e5a4f4
