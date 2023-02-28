From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] lisp-modules: init
Date: Tue, 28 Feb 2023 20:02:45 +0000
Message-ID: <218870.patch.9e860e41eb29@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870/commits/9e860e41eb29670601c7d5b8a2dcb536f968d476
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/Uthar/nix-cl
Commit ebeb76057abf01029067f1ebe0ae6fae90848bfe
---
 pkgs/development/lisp-modules/builder.lisp    |    18 +
 pkgs/development/lisp-modules/import/api.lisp |    18 +
 .../lisp-modules/import/database/sqlite.lisp  |   176 +
 pkgs/development/lisp-modules/import/init.sql |    41 +
 .../development/lisp-modules/import/main.lisp |    42 +
 pkgs/development/lisp-modules/import/nix.lisp |    81 +
 .../import/org.lispbuilds.nix.asd             |    28 +
 .../import/repository/quicklisp.lisp          |   199 +
 .../development/lisp-modules/import/util.lisp |    16 +
 pkgs/development/lisp-modules/imported.nix    | 58916 ++++++++++++++++
 pkgs/development/lisp-modules/nix-cl.nix      |   293 +
 pkgs/development/lisp-modules/packages.nix    |   502 +
 .../cl-freetype2-fix-grovel-includes.patch    |    16 +
 .../cl-liballegro-nuklear-missing-dll.patch   |    17 +
 .../patches/cl-sat-binary-from-path.patch     |    26 +
 .../magicl-dont-build-fortran-twice.patch     |    21 +
 .../patches/qt-libs-dont-download.patch       |    36 +
 .../patches/qtools-use-nix-libs.patch         |    19 +
 .../patches/swank-pure-paths.patch            |    28 +
 pkgs/development/lisp-modules/ql-import.lisp  |     6 +
 pkgs/development/lisp-modules/ql.nix          |   206 +
 pkgs/development/lisp-modules/setup-hook.sh   |    56 +
 pkgs/development/lisp-modules/shell.nix       |    16 +
 23 files changed, 60777 insertions(+)
 create mode 100644 pkgs/development/lisp-modules/builder.lisp
 create mode 100644 pkgs/development/lisp-modules/import/api.lisp
 create mode 100644 pkgs/development/lisp-modules/import/database/sqlite.lisp
 create mode 100644 pkgs/development/lisp-modules/import/init.sql
 create mode 100644 pkgs/development/lisp-modules/import/main.lisp
 create mode 100644 pkgs/development/lisp-modules/import/nix.lisp
 create mode 100644 pkgs/development/lisp-modules/import/org.lispbuilds.nix.asd
 create mode 100644 pkgs/development/lisp-modules/import/repository/quicklisp.lisp
 create mode 100644 pkgs/development/lisp-modules/import/util.lisp
 create mode 100644 pkgs/development/lisp-modules/imported.nix
 create mode 100644 pkgs/development/lisp-modules/nix-cl.nix
 create mode 100644 pkgs/development/lisp-modules/packages.nix
 create mode 100644 pkgs/development/lisp-modules/patches/cl-freetype2-fix-grovel-includes.patch
 create mode 100644 pkgs/development/lisp-modules/patches/cl-liballegro-nuklear-missing-dll.patch
 create mode 100644 pkgs/development/lisp-modules/patches/cl-sat-binary-from-path.patch
 create mode 100644 pkgs/development/lisp-modules/patches/magicl-dont-build-fortran-twice.patch
 create mode 100644 pkgs/development/lisp-modules/patches/qt-libs-dont-download.patch
 create mode 100644 pkgs/development/lisp-modules/patches/qtools-use-nix-libs.patch
 create mode 100644 pkgs/development/lisp-modules/patches/swank-pure-paths.patch
 create mode 100644 pkgs/development/lisp-modules/ql-import.lisp
 create mode 100644 pkgs/development/lisp-modules/ql.nix
 create mode 100644 pkgs/development/lisp-modules/setup-hook.sh
 create mode 100644 pkgs/development/lisp-modules/shell.nix

[nixlore: this patch is 2603198 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/lisp-modules/builder.lisp b/pkgs/development/lisp-modules/builder.lisp
diff --git a/pkgs/development/lisp-modules/import/api.lisp b/pkgs/development/lisp-modules/import/api.lisp
diff --git a/pkgs/development/lisp-modules/import/database/sqlite.lisp b/pkgs/development/lisp-modules/import/database/sqlite.lisp
diff --git a/pkgs/development/lisp-modules/import/init.sql b/pkgs/development/lisp-modules/import/init.sql
diff --git a/pkgs/development/lisp-modules/import/main.lisp b/pkgs/development/lisp-modules/import/main.lisp
diff --git a/pkgs/development/lisp-modules/import/nix.lisp b/pkgs/development/lisp-modules/import/nix.lisp
diff --git a/pkgs/development/lisp-modules/import/org.lispbuilds.nix.asd b/pkgs/development/lisp-modules/import/org.lispbuilds.nix.asd
diff --git a/pkgs/development/lisp-modules/import/repository/quicklisp.lisp b/pkgs/development/lisp-modules/import/repository/quicklisp.lisp
diff --git a/pkgs/development/lisp-modules/import/util.lisp b/pkgs/development/lisp-modules/import/util.lisp
diff --git a/pkgs/development/lisp-modules/imported.nix b/pkgs/development/lisp-modules/imported.nix
diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
diff --git a/pkgs/development/lisp-modules/patches/cl-freetype2-fix-grovel-includes.patch b/pkgs/development/lisp-modules/patches/cl-freetype2-fix-grovel-includes.patch
diff --git a/pkgs/development/lisp-modules/patches/cl-liballegro-nuklear-missing-dll.patch b/pkgs/development/lisp-modules/patches/cl-liballegro-nuklear-missing-dll.patch
diff --git a/pkgs/development/lisp-modules/patches/cl-sat-binary-from-path.patch b/pkgs/development/lisp-modules/patches/cl-sat-binary-from-path.patch
diff --git a/pkgs/development/lisp-modules/patches/magicl-dont-build-fortran-twice.patch b/pkgs/development/lisp-modules/patches/magicl-dont-build-fortran-twice.patch
diff --git a/pkgs/development/lisp-modules/patches/qt-libs-dont-download.patch b/pkgs/development/lisp-modules/patches/qt-libs-dont-download.patch
diff --git a/pkgs/development/lisp-modules/patches/qtools-use-nix-libs.patch b/pkgs/development/lisp-modules/patches/qtools-use-nix-libs.patch
diff --git a/pkgs/development/lisp-modules/patches/swank-pure-paths.patch b/pkgs/development/lisp-modules/patches/swank-pure-paths.patch
diff --git a/pkgs/development/lisp-modules/ql-import.lisp b/pkgs/development/lisp-modules/ql-import.lisp
diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
diff --git a/pkgs/development/lisp-modules/setup-hook.sh b/pkgs/development/lisp-modules/setup-hook.sh
diff --git a/pkgs/development/lisp-modules/shell.nix b/pkgs/development/lisp-modules/shell.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9e860e41eb29670601c7d5b8a2dcb536f968d476.patch
