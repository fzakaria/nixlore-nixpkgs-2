From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] sbcl: init 2.1.2, default 2.0.8 -> 2.1.2
Date: Sun, 28 Mar 2021 16:22:46 +0000
Message-ID: <117892.patch.b4d085cb9aaa@nixpkgs.nixlore.dev>
In-Reply-To: <117892@nixpkgs.nixlore.dev>
References: <117892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117892/commits/b4d085cb9aaa1ab8edd371518416e6d9da36f580
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/2.0.8.nix   | 4 ++++
 pkgs/development/compilers/sbcl/2.1.2.nix   | 4 ++++
 pkgs/development/compilers/sbcl/default.nix | 4 ----
 pkgs/top-level/all-packages.nix             | 4 +++-
 4 files changed, 11 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/compilers/sbcl/2.0.8.nix
 create mode 100644 pkgs/development/compilers/sbcl/2.1.2.nix
 delete mode 100644 pkgs/development/compilers/sbcl/default.nix

diff --git a/pkgs/development/compilers/sbcl/2.0.8.nix b/pkgs/development/compilers/sbcl/2.0.8.nix
new file mode 100644
index 000000000000..bbc171a8d986
--- /dev/null
+++ b/pkgs/development/compilers/sbcl/2.0.8.nix
@@ -0,0 +1,4 @@
+import ./common.nix {
+  version = "2.0.8";
+  sha256 = "1xwrwvps7drrpyw3wg5h3g2qajmkwqs9gz0fdw1ns9adp7vld390";
+}
diff --git a/pkgs/development/compilers/sbcl/2.1.2.nix b/pkgs/development/compilers/sbcl/2.1.2.nix
new file mode 100644
index 000000000000..4f4c85b286c7
--- /dev/null
+++ b/pkgs/development/compilers/sbcl/2.1.2.nix
@@ -0,0 +1,4 @@
+import ./common.nix {
+  version = "2.1.2";
+  sha256 = "sha256:02scrqyp2izsd8xjm2k5j5lhn4pdhd202jlcb54ysmcqjd80awdp";
+}
diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
deleted file mode 100644
index bbc171a8d986..000000000000
--- a/pkgs/development/compilers/sbcl/default.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common.nix {
-  version = "2.0.8";
-  sha256 = "1xwrwvps7drrpyw3wg5h3g2qajmkwqs9gz0fdw1ns9adp7vld390";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3d77cdf132f..8bee41320a16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11195,9 +11195,11 @@ in
   sagittarius-scheme = callPackage ../development/compilers/sagittarius-scheme {};
 
   sbclBootstrap = callPackage ../development/compilers/sbcl/bootstrap.nix {};
+  sbcl_2_0_8 = callPackage ../development/compilers/sbcl/2.0.8.nix {};
   sbcl_2_0_9 = callPackage ../development/compilers/sbcl/2.0.9.nix {};
   sbcl_2_1_1 = callPackage ../development/compilers/sbcl/2.1.1.nix {};
-  sbcl = callPackage ../development/compilers/sbcl {};
+  sbcl_2_1_2 = callPackage ../development/compilers/sbcl/2.1.2.nix {};
+  sbcl = sbcl_2_1_2;
 
   scala_2_10 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.10"; jre = jdk8; };
   scala_2_11 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.11"; jre = jdk8; };
