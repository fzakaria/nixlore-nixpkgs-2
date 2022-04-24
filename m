From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add alternative lisp-modules implementation
Date: Sun, 24 Apr 2022 22:15:51 +0000
Message-ID: <170149.patch.7ac6f7279d7a@nixpkgs.nixlore.dev>
In-Reply-To: <170149@nixpkgs.nixlore.dev>
References: <170149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170149/commits/7ac6f7279d7a37664f68b6c8d7b61ad638d558fa
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

based on https://github.com/Uthar/nix-cl/commit/4c4cef812e67677a55a2a949e49dd109ae1fcf93
---
 .../lisp-modules-new/.gitattributes           |     1 +
 pkgs/development/lisp-modules-new/.gitignore  |     3 +
 pkgs/development/lisp-modules-new/doc/api.md  |   197 +
 .../lisp-modules-new/doc/nix-cl.md            |    98 +
 .../lisp-modules-new/doc/quicklisp.md         |    54 +
 .../lisp-modules-new/doc/quirks.md            |     5 +
 .../examples/abcl-package-set.nix             |    24 +
 .../examples/abcl-with-packages.nix           |    23 +
 .../examples/bordeaux-threads.nix             |    43 +
 .../examples/sbcl-with-bt.nix                 |    31 +
 .../lisp-modules-new/import/api.lisp          |    18 +
 .../import/database/sqlite.lisp               |   134 +
 .../lisp-modules-new/import/init.sql          |    41 +
 .../lisp-modules-new/import/main.lisp         |    40 +
 .../lisp-modules-new/import/nix.lisp          |    81 +
 .../import/org.lispbuilds.nix.asd             |    24 +
 .../import/repository/quicklisp.lisp          |   199 +
 .../lisp-modules-new/import/util.lisp         |    16 +
 .../development/lisp-modules-new/imported.nix | 65675 ++++++++++++++++
 .../lisp-modules-new/lisp-packages.nix        |   432 +
 .../lisp-modules-new/old-make-wrapper.sh      |   155 +
 .../development/lisp-modules-new/packages.nix |   369 +
 .../patches/swank-pure-paths.patch            |    28 +
 .../lisp-modules-new/ql-import.lisp           |     6 +
 pkgs/development/lisp-modules-new/ql.nix      |   140 +
 pkgs/development/lisp-modules-new/readme.md   |    34 +
 pkgs/development/lisp-modules-new/shell.nix   |     7 +
 .../test/lispPackagesToTest.txt               |   395 +
 .../lisp-modules-new/test/test.lisp           |    94 +
 pkgs/top-level/all-packages.nix               |     3 +
 30 files changed, 68370 insertions(+)
 create mode 100644 pkgs/development/lisp-modules-new/.gitattributes
 create mode 100644 pkgs/development/lisp-modules-new/.gitignore
 create mode 100644 pkgs/development/lisp-modules-new/doc/api.md
 create mode 100644 pkgs/development/lisp-modules-new/doc/nix-cl.md
 create mode 100644 pkgs/development/lisp-modules-new/doc/quicklisp.md
 create mode 100644 pkgs/development/lisp-modules-new/doc/quirks.md
 create mode 100644 pkgs/development/lisp-modules-new/examples/abcl-package-set.nix
 create mode 100644 pkgs/development/lisp-modules-new/examples/abcl-with-packages.nix
 create mode 100644 pkgs/development/lisp-modules-new/examples/bordeaux-threads.nix
 create mode 100644 pkgs/development/lisp-modules-new/examples/sbcl-with-bt.nix
 create mode 100644 pkgs/development/lisp-modules-new/import/api.lisp
 create mode 100644 pkgs/development/lisp-modules-new/import/database/sqlite.lisp
 create mode 100644 pkgs/development/lisp-modules-new/import/init.sql
 create mode 100644 pkgs/development/lisp-modules-new/import/main.lisp
 create mode 100644 pkgs/development/lisp-modules-new/import/nix.lisp
 create mode 100644 pkgs/development/lisp-modules-new/import/org.lispbuilds.nix.asd
 create mode 100644 pkgs/development/lisp-modules-new/import/repository/quicklisp.lisp
 create mode 100644 pkgs/development/lisp-modules-new/import/util.lisp
 create mode 100644 pkgs/development/lisp-modules-new/imported.nix
 create mode 100644 pkgs/development/lisp-modules-new/lisp-packages.nix
 create mode 100644 pkgs/development/lisp-modules-new/old-make-wrapper.sh
 create mode 100644 pkgs/development/lisp-modules-new/packages.nix
 create mode 100644 pkgs/development/lisp-modules-new/patches/swank-pure-paths.patch
 create mode 100644 pkgs/development/lisp-modules-new/ql-import.lisp
 create mode 100644 pkgs/development/lisp-modules-new/ql.nix
 create mode 100644 pkgs/development/lisp-modules-new/readme.md
 create mode 100644 pkgs/development/lisp-modules-new/shell.nix
 create mode 100644 pkgs/development/lisp-modules-new/test/lispPackagesToTest.txt
 create mode 100755 pkgs/development/lisp-modules-new/test/test.lisp

[nixlore: this patch is 2804652 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/lisp-modules-new/.gitattributes b/pkgs/development/lisp-modules-new/.gitattributes
diff --git a/pkgs/development/lisp-modules-new/.gitignore b/pkgs/development/lisp-modules-new/.gitignore
diff --git a/pkgs/development/lisp-modules-new/doc/api.md b/pkgs/development/lisp-modules-new/doc/api.md
diff --git a/pkgs/development/lisp-modules-new/doc/nix-cl.md b/pkgs/development/lisp-modules-new/doc/nix-cl.md
diff --git a/pkgs/development/lisp-modules-new/doc/quicklisp.md b/pkgs/development/lisp-modules-new/doc/quicklisp.md
diff --git a/pkgs/development/lisp-modules-new/doc/quirks.md b/pkgs/development/lisp-modules-new/doc/quirks.md
diff --git a/pkgs/development/lisp-modules-new/examples/abcl-package-set.nix b/pkgs/development/lisp-modules-new/examples/abcl-package-set.nix
diff --git a/pkgs/development/lisp-modules-new/examples/abcl-with-packages.nix b/pkgs/development/lisp-modules-new/examples/abcl-with-packages.nix
diff --git a/pkgs/development/lisp-modules-new/examples/bordeaux-threads.nix b/pkgs/development/lisp-modules-new/examples/bordeaux-threads.nix
diff --git a/pkgs/development/lisp-modules-new/examples/sbcl-with-bt.nix b/pkgs/development/lisp-modules-new/examples/sbcl-with-bt.nix
diff --git a/pkgs/development/lisp-modules-new/import/api.lisp b/pkgs/development/lisp-modules-new/import/api.lisp
diff --git a/pkgs/development/lisp-modules-new/import/database/sqlite.lisp b/pkgs/development/lisp-modules-new/import/database/sqlite.lisp
diff --git a/pkgs/development/lisp-modules-new/import/init.sql b/pkgs/development/lisp-modules-new/import/init.sql
diff --git a/pkgs/development/lisp-modules-new/import/main.lisp b/pkgs/development/lisp-modules-new/import/main.lisp
diff --git a/pkgs/development/lisp-modules-new/import/nix.lisp b/pkgs/development/lisp-modules-new/import/nix.lisp
diff --git a/pkgs/development/lisp-modules-new/import/org.lispbuilds.nix.asd b/pkgs/development/lisp-modules-new/import/org.lispbuilds.nix.asd
diff --git a/pkgs/development/lisp-modules-new/import/repository/quicklisp.lisp b/pkgs/development/lisp-modules-new/import/repository/quicklisp.lisp
diff --git a/pkgs/development/lisp-modules-new/import/util.lisp b/pkgs/development/lisp-modules-new/import/util.lisp
diff --git a/pkgs/development/lisp-modules-new/imported.nix b/pkgs/development/lisp-modules-new/imported.nix
diff --git a/pkgs/development/lisp-modules-new/lisp-packages.nix b/pkgs/development/lisp-modules-new/lisp-packages.nix
diff --git a/pkgs/development/lisp-modules-new/old-make-wrapper.sh b/pkgs/development/lisp-modules-new/old-make-wrapper.sh
diff --git a/pkgs/development/lisp-modules-new/packages.nix b/pkgs/development/lisp-modules-new/packages.nix
diff --git a/pkgs/development/lisp-modules-new/patches/swank-pure-paths.patch b/pkgs/development/lisp-modules-new/patches/swank-pure-paths.patch
diff --git a/pkgs/development/lisp-modules-new/ql-import.lisp b/pkgs/development/lisp-modules-new/ql-import.lisp
diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
diff --git a/pkgs/development/lisp-modules-new/readme.md b/pkgs/development/lisp-modules-new/readme.md
diff --git a/pkgs/development/lisp-modules-new/shell.nix b/pkgs/development/lisp-modules-new/shell.nix
diff --git a/pkgs/development/lisp-modules-new/test/lispPackagesToTest.txt b/pkgs/development/lisp-modules-new/test/lispPackagesToTest.txt
diff --git a/pkgs/development/lisp-modules-new/test/test.lisp b/pkgs/development/lisp-modules-new/test/test.lisp
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7ac6f7279d7a37664f68b6c8d7b61ad638d558fa.patch
