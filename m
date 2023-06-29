From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc: change "-stage-static" to "-nolibc" and "-stage-final" to ""
Date: Thu, 29 Jun 2023 20:06:29 +0000
Message-ID: <240596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240596
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since

- https://github.com/NixOS/nixpkgs/pull/238154
 
our cross compiler bootstrap no longer has a "static only" stage.  To avoid confusion, `crossStageStatic` was renamed `gccWithoutTargetLibc`; this is just an attrname so it didn't have to go to `staging`.   Removing the `-stage-static` from the corresponding `pnames` does however have to go to `staging`.  That's what this PR does.

This commit changes the target suffix for the first-stage cross compiler from `-stage-static` to `-nolibc`, and eliminates the target suffix from the final-stage cross compiler (previously `-stage-final`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/240596
base-commit: e6c76b75669b920714c48a1445d0416faca92114
