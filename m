From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixVersions: remove 2.4 to 2.9
Date: Tue, 17 Jan 2023 02:02:15 +0000
Message-ID: <211172.patch.8afd75313dc6@nixpkgs.nixlore.dev>
In-Reply-To: <211172@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172/commits/8afd75313dc6d9d128c59b2ce571c2e4e9488416
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 12 ++++++++++
 .../nix/versions/2.4/default.nix              | 12 ----------
 .../nix/versions/2.5/default.nix              | 11 ---------
 .../nix/versions/2.6/default.nix              | 14 -----------
 .../nix/versions/2.7/default.nix              | 23 -------------------
 .../nix/versions/2.8/default.nix              | 14 -----------
 .../nix/versions/2.9/default.nix              | 22 ------------------
 7 files changed, 12 insertions(+), 96 deletions(-)
 delete mode 100644 pkgs/tools/package-management/nix/versions/2.4/default.nix
 delete mode 100644 pkgs/tools/package-management/nix/versions/2.5/default.nix
 delete mode 100644 pkgs/tools/package-management/nix/versions/2.6/default.nix
 delete mode 100644 pkgs/tools/package-management/nix/versions/2.7/default.nix
 delete mode 100644 pkgs/tools/package-management/nix/versions/2.8/default.nix
 delete mode 100644 pkgs/tools/package-management/nix/versions/2.9/default.nix

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index d9e21c244ddd..49e9c991bdd3 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -131,6 +131,18 @@ in lib.makeExtensible (self: {
   # conflict with every subsequent rebase that touches nearby
   # lines of code.
 
+  nix_2_4 = throw "nixVersions.nix_2_4 has been removed";
+
+  nix_2_5 = throw "nixVersions.nix_2_5 has been removed";
+
+  nix_2_6 = throw "nixVersions.nix_2_6 has been removed";
+
+  nix_2_7 = throw "nixVersions.nix_2_7 has been removed";
+
+  nix_2_8 = throw "nixVersions.nix_2_8 has been removed";
+
+  nix_2_9 = throw "nixVersions.nix_2_9 has been removed";
+
 } //
 
 (let
diff --git a/pkgs/tools/package-management/nix/versions/2.4/default.nix b/pkgs/tools/package-management/nix/versions/2.4/default.nix
deleted file mode 100644
index e8bb8cc1450d..000000000000
--- a/pkgs/tools/package-management/nix/versions/2.4/default.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ common
-, fetchurl
-, ...
-}:
-
-common {
-  version = "2.4";
-  hash = "sha256-op48CCDgLHK0qV1Batz4Ln5FqBiRjlE6qHTiZgt3b6k=";
-  # https://github.com/NixOS/nix/pull/5537
-  patches = [ ../../patches/install-nlohmann_json-headers.patch ];
-}
-
diff --git a/pkgs/tools/package-management/nix/versions/2.5/default.nix b/pkgs/tools/package-management/nix/versions/2.5/default.nix
deleted file mode 100644
index 22c09fb0342e..000000000000
--- a/pkgs/tools/package-management/nix/versions/2.5/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ common
-, ...
-}:
-
-common {
-  version = "2.5.1";
-  hash = "sha256-GOsiqy9EaTwDn2PLZ4eFj1VkXcBUbqrqHehRE9GuGdU=";
-  # https://github.com/NixOS/nix/pull/5536
-  patches = [ ../../patches/install-nlohmann_json-headers.patch ];
-}
-
diff --git a/pkgs/tools/package-management/nix/versions/2.6/default.nix b/pkgs/tools/package-management/nix/versions/2.6/default.nix
deleted file mode 100644
index a165548b6f98..000000000000
--- a/pkgs/tools/package-management/nix/versions/2.6/default.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ common
-, patch-monitorfdhup
-, ...
-}:
-
-common {
-  version = "2.6.1";
-  hash = "sha256-E9iQ7f+9Z6xFcUvvfksTEfn8LsDfzmwrcRBC//5B3V0=";
-  patches = [
-    patch-monitorfdhup
-  ];
-}
-
-
diff --git a/pkgs/tools/package-management/nix/versions/2.7/default.nix b/pkgs/tools/package-management/nix/versions/2.7/default.nix
deleted file mode 100644
index d55816152adf..000000000000
--- a/pkgs/tools/package-management/nix/versions/2.7/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ common
-, fetchpatch
-, patch-monitorfdhup
-, ...
-}:
-
-common {
-  version = "2.7.0";
-  hash = "sha256-m8tqCS6uHveDon5GSro5yZor9H+sHeh+v/veF1IGw24=";
-  patches = [
-    # remove when there's a 2.7.1 release
-    # https://github.com/NixOS/nix/pull/6297
-    # https://github.com/NixOS/nix/issues/6243
-    # https://github.com/NixOS/nixpkgs/issues/163374
-    (fetchpatch {
-      url = "https://github.com/NixOS/nix/commit/c9afca59e87afe7d716101e6a75565b4f4b631f7.patch";
-      hash = "sha256-xz7QnWVCI12lX1+K/Zr9UpB93b10t1HS9y/5n5FYf8Q=";
-    })
-    ../../patches/flaky-tests.patch
-    patch-monitorfdhup
-  ];
-}
-
diff --git a/pkgs/tools/package-management/nix/versions/2.8/default.nix b/pkgs/tools/package-management/nix/versions/2.8/default.nix
deleted file mode 100644
index c016c9fb6320..000000000000
--- a/pkgs/tools/package-management/nix/versions/2.8/default.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ common
-, patch-monitorfdhup
-, ...
-}:
-
-common {
-  version = "2.8.1";
-  hash = "sha256-zldZ4SiwkISFXxrbY/UdwooIZ3Z/I6qKxtpc3zD0T/o=";
-  patches = [
-    ../../patches/flaky-tests.patch
-    patch-monitorfdhup
-  ];
-}
-
diff --git a/pkgs/tools/package-management/nix/versions/2.9/default.nix b/pkgs/tools/package-management/nix/versions/2.9/default.nix
deleted file mode 100644
index cea81eaa95a6..000000000000
--- a/pkgs/tools/package-management/nix/versions/2.9/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ common
-, fetchpatch
-, patch-sqlite-exception
-, patch-monitorfdhup
-, ...
-}:
-
-common {
-  version = "2.9.2";
-  hash = "sha256-uZCaBo9rdWRO/AlQMvVVjpAwzYijB2H5KKQqde6eHkg=";
-  patches = [
-    (fetchpatch {
-      # https://github.com/NixOS/nix/pull/7283
-      name = "fix-requires-non-existing-output.patch";
-      url = "https://github.com/NixOS/nix/commit/3ade5f5d6026b825a80bdcc221058c4f14e10a27.patch";
-      hash = "sha256-s1ybRFCjQaSGj7LKu0Z5g7UiHqdJGeD+iPoQL0vaiS0=";
-    })
-    patch-sqlite-exception
-    patch-monitorfdhup
-    ../../patches/flaky-tests.patch
-  ];
-}
