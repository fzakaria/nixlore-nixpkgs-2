From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove dead `make-symlinks` builder
Date: Wed, 16 Nov 2022 10:23:19 +0000
Message-ID: <201472.patch.4d68c2f0ba40@nixpkgs.nixlore.dev>
In-Reply-To: <201472@nixpkgs.nixlore.dev>
References: <201472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201472/commits/4d68c2f0ba402642584f17c6b5fe478d32087c3f
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in 5808ac7148850a79d9ff59e37368bdd13f187adf, never used again
after b06335a835ac8b7bc40c77e0089e8e8556bac3cc.
---
 pkgs/build-support/make-symlinks/builder.sh  | 9 ---------
 pkgs/build-support/make-symlinks/default.nix | 7 -------
 2 files changed, 16 deletions(-)
 delete mode 100644 pkgs/build-support/make-symlinks/builder.sh
 delete mode 100644 pkgs/build-support/make-symlinks/default.nix

diff --git a/pkgs/build-support/make-symlinks/builder.sh b/pkgs/build-support/make-symlinks/builder.sh
deleted file mode 100644
index 70f1d2ca1b25..000000000000
--- a/pkgs/build-support/make-symlinks/builder.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-source $stdenv/setup
-
-mkdir $out
-for file in $files
-do
-  subdir=`dirname $file`
-  mkdir -p $out/$subdir
-  ln -s $dir/$file $out/$file
-done
diff --git a/pkgs/build-support/make-symlinks/default.nix b/pkgs/build-support/make-symlinks/default.nix
deleted file mode 100644
index 30584aceb9f8..000000000000
--- a/pkgs/build-support/make-symlinks/default.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{name ? "", stdenv, dir, files}:
-
-stdenv.mkDerivation {
-  inherit dir files;
-  name = if name == "" then dir.name else name;
-  builder = ./builder.sh;
-}
