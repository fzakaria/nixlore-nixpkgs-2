From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bring over a bunch of changes from nix-cl, and change the api to just a single function - mkLisp
Date: Mon, 07 Nov 2022 02:03:39 +0000
Message-ID: <199955.patch.f6a111d9569d@nixpkgs.nixlore.dev>
In-Reply-To: <199955@nixpkgs.nixlore.dev>
References: <199955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199955/commits/f6a111d9569d1c24c149105b11ed4a18a2353786
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-new/COPYING     |  22 +
 .../development/lisp-modules-new/builder.lisp |  14 +
 pkgs/development/lisp-modules-new/default.nix |  22 +
 pkgs/development/lisp-modules-new/doc/api.md  |  35 +-
 .../lisp-modules-new/doc/quicklisp.md         |   4 +-
 .../lisp-modules-new/doc/tutorial.md          | 348 +++++++
 .../examples/abcl-package-set.nix             |   9 +-
 .../examples/abcl-with-packages.nix           |   9 +-
 .../examples/bordeaux-threads.nix             |  15 +-
 .../examples/sbcl-with-bt.nix                 |   9 +-
 pkgs/development/lisp-modules-new/flake.lock  |  58 ++
 pkgs/development/lisp-modules-new/flake.nix   |  18 +
 .../import/database/sqlite.lisp               |  26 +-
 .../lisp-modules-new/import/main.lisp         |   1 +
 .../lisp-modules-new/import/nix.lisp          |   2 +-
 .../import/org.lispbuilds.nix.asd             |   4 +
 .../development/lisp-modules-new/imported.nix | 937 +++++++++---------
 .../lisp-modules-new/lisp-packages.nix        | 424 --------
 .../lisp-modules-new/lispPackages.txt         | 384 +++++++
 pkgs/development/lisp-modules-new/nix-cl.nix  | 453 +++++++++
 .../lisp-modules-new/old-make-wrapper.sh      | 155 ---
 .../development/lisp-modules-new/packages.nix |  58 +-
 pkgs/development/lisp-modules-new/ql.nix      |   6 +-
 pkgs/development/lisp-modules-new/readme.md   |  26 +-
 pkgs/development/lisp-modules-new/shell.nix   |   7 +-
 .../lisp-modules-new/test-lisp.lisp           |  96 ++
 .../test/lispPackagesToTest.txt               | 395 --------
 .../lisp-modules-new/test/test.lisp           |  94 --
 .../lisp-modules-new/testFixDuplicateAsds.nix |  40 +
 pkgs/top-level/all-packages.nix               |  31 +-
 30 files changed, 2078 insertions(+), 1624 deletions(-)
 create mode 100644 pkgs/development/lisp-modules-new/COPYING
 create mode 100644 pkgs/development/lisp-modules-new/builder.lisp
 create mode 100644 pkgs/development/lisp-modules-new/default.nix
 create mode 100644 pkgs/development/lisp-modules-new/doc/tutorial.md
 create mode 100644 pkgs/development/lisp-modules-new/flake.lock
 create mode 100644 pkgs/development/lisp-modules-new/flake.nix
 delete mode 100644 pkgs/development/lisp-modules-new/lisp-packages.nix
 create mode 100644 pkgs/development/lisp-modules-new/lispPackages.txt
 create mode 100644 pkgs/development/lisp-modules-new/nix-cl.nix
 delete mode 100644 pkgs/development/lisp-modules-new/old-make-wrapper.sh
 create mode 100755 pkgs/development/lisp-modules-new/test-lisp.lisp
 delete mode 100644 pkgs/development/lisp-modules-new/test/lispPackagesToTest.txt
 delete mode 100755 pkgs/development/lisp-modules-new/test/test.lisp
 create mode 100644 pkgs/development/lisp-modules-new/testFixDuplicateAsds.nix

[nixlore: this patch is 336399 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/lisp-modules-new/COPYING b/pkgs/development/lisp-modules-new/COPYING
diff --git a/pkgs/development/lisp-modules-new/builder.lisp b/pkgs/development/lisp-modules-new/builder.lisp
diff --git a/pkgs/development/lisp-modules-new/default.nix b/pkgs/development/lisp-modules-new/default.nix
diff --git a/pkgs/development/lisp-modules-new/doc/api.md b/pkgs/development/lisp-modules-new/doc/api.md
diff --git a/pkgs/development/lisp-modules-new/doc/quicklisp.md b/pkgs/development/lisp-modules-new/doc/quicklisp.md
diff --git a/pkgs/development/lisp-modules-new/doc/tutorial.md b/pkgs/development/lisp-modules-new/doc/tutorial.md
diff --git a/pkgs/development/lisp-modules-new/examples/abcl-package-set.nix b/pkgs/development/lisp-modules-new/examples/abcl-package-set.nix
diff --git a/pkgs/development/lisp-modules-new/examples/abcl-with-packages.nix b/pkgs/development/lisp-modules-new/examples/abcl-with-packages.nix
diff --git a/pkgs/development/lisp-modules-new/examples/bordeaux-threads.nix b/pkgs/development/lisp-modules-new/examples/bordeaux-threads.nix
diff --git a/pkgs/development/lisp-modules-new/examples/sbcl-with-bt.nix b/pkgs/development/lisp-modules-new/examples/sbcl-with-bt.nix
diff --git a/pkgs/development/lisp-modules-new/flake.lock b/pkgs/development/lisp-modules-new/flake.lock
diff --git a/pkgs/development/lisp-modules-new/flake.nix b/pkgs/development/lisp-modules-new/flake.nix
diff --git a/pkgs/development/lisp-modules-new/import/database/sqlite.lisp b/pkgs/development/lisp-modules-new/import/database/sqlite.lisp
diff --git a/pkgs/development/lisp-modules-new/import/main.lisp b/pkgs/development/lisp-modules-new/import/main.lisp
diff --git a/pkgs/development/lisp-modules-new/import/nix.lisp b/pkgs/development/lisp-modules-new/import/nix.lisp
diff --git a/pkgs/development/lisp-modules-new/import/org.lispbuilds.nix.asd b/pkgs/development/lisp-modules-new/import/org.lispbuilds.nix.asd
diff --git a/pkgs/development/lisp-modules-new/imported.nix b/pkgs/development/lisp-modules-new/imported.nix
diff --git a/pkgs/development/lisp-modules-new/lisp-packages.nix b/pkgs/development/lisp-modules-new/lisp-packages.nix
diff --git a/pkgs/development/lisp-modules-new/lispPackages.txt b/pkgs/development/lisp-modules-new/lispPackages.txt
diff --git a/pkgs/development/lisp-modules-new/nix-cl.nix b/pkgs/development/lisp-modules-new/nix-cl.nix
diff --git a/pkgs/development/lisp-modules-new/old-make-wrapper.sh b/pkgs/development/lisp-modules-new/old-make-wrapper.sh
diff --git a/pkgs/development/lisp-modules-new/packages.nix b/pkgs/development/lisp-modules-new/packages.nix
diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
diff --git a/pkgs/development/lisp-modules-new/readme.md b/pkgs/development/lisp-modules-new/readme.md
diff --git a/pkgs/development/lisp-modules-new/shell.nix b/pkgs/development/lisp-modules-new/shell.nix
diff --git a/pkgs/development/lisp-modules-new/test-lisp.lisp b/pkgs/development/lisp-modules-new/test-lisp.lisp
diff --git a/pkgs/development/lisp-modules-new/test/lispPackagesToTest.txt b/pkgs/development/lisp-modules-new/test/lispPackagesToTest.txt
diff --git a/pkgs/development/lisp-modules-new/test/test.lisp b/pkgs/development/lisp-modules-new/test/test.lisp
diff --git a/pkgs/development/lisp-modules-new/testFixDuplicateAsds.nix b/pkgs/development/lisp-modules-new/testFixDuplicateAsds.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f6a111d9569d1c24c149105b11ed4a18a2353786.patch
