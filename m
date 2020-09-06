From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] texinfo: Depend on gettext on Darwin
Date: Sun, 06 Sep 2020 14:09:11 +0000
Message-ID: <97289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97289
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

texinfo version 6.7 requires libintl.h which on Linux is provided
by the libc. On Darwin, this lib should be provided by [gettext](https://git.savannah.gnu.org/gitweb/?p=gettext.git;a=blob;f=gettext-runtime/intl/Makefile.am;hb=e645b7d56385200610d9ca0babc5006d1d5f552b#l254) instead.

@NixOS/darwin-maintainers I cannot test this myself, can one of you please verify this PR? Thanks! 

If this tests well we should be able to revert b23940e

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97289
base-commit: 5ceea5705a1c3346d17ee44728ed442699f48863
