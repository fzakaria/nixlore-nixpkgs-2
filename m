From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm_{5..12}: fix tests against upcoming gcc-12
Date: Fri, 10 Dec 2021 09:09:43 +0000
Message-ID: <150018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150018
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://gcc.gnu.org/PR103598 we found out that gcc-12
changed `__PRETTY_FUNCTION__` slightly and broke llvm-12 (and older)
tests that rely on exact type match. llvm-13 already removed the
qualified names from the expected output.

This change changes expected output to avoid `llvm::` namespace prefix.
This is enough to get tests pass on x86_64 again.

Tested against this week's gcc-12 and against gcc-10.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150018
base-commit: b22e2404e36a10e9a3574f49f0939f4e08eafda3
