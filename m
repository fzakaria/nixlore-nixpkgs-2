From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-md2man: switch to buildGoModule
Date: Wed, 31 Mar 2021 07:05:03 +0000
Message-ID: <118124.patch.8eb8bbd82468@nixpkgs.nixlore.dev>
In-Reply-To: <118124@nixpkgs.nixlore.dev>
References: <118124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118124/commits/8eb8bbd824682f2b9513b73fc1a0e2d854b4c923
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also rename dir to match attribute.
---
 .../tools/misc/go-md2man/default.nix          | 23 +++++++++++++++++++
 .../development/tools/misc/md2man/default.nix | 23 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 24 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/tools/misc/go-md2man/default.nix
 delete mode 100644 pkgs/development/tools/misc/md2man/default.nix

diff --git a/pkgs/development/tools/misc/go-md2man/default.nix b/pkgs/development/tools/misc/go-md2man/default.nix
new file mode 100644
index 000000000000..fe43da91b54b
--- /dev/null
+++ b/pkgs/development/tools/misc/go-md2man/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "go-md2man";
+  version = "2.0.0";
+
+  vendorSha256 = null;
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "cpuguy83";
+    repo = "go-md2man";
+    sha256 = "0r1f7v475dxxgzqci1mxfliwadcrk86ippflx9n411325l4g3ghv";
+  };
+
+  meta = with lib; {
+    description = "Go tool to convert markdown to man pages";
+    license = licenses.mit;
+    homepage = "https://github.com/cpuguy83/go-md2man";
+    maintainers = with maintainers; [offline];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/misc/md2man/default.nix b/pkgs/development/tools/misc/md2man/default.nix
deleted file mode 100644
index 7db3c902c7cf..000000000000
--- a/pkgs/development/tools/misc/md2man/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
-
-buildGoPackage rec {
-  pname = "go-md2man";
-  version = "2.0.0";
-
-  goPackagePath = "github.com/cpuguy83/go-md2man";
-
-  src = fetchFromGitHub {
-    rev = "v${version}";
-    owner = "cpuguy83";
-    repo = "go-md2man";
-    sha256 = "0r1f7v475dxxgzqci1mxfliwadcrk86ippflx9n411325l4g3ghv";
-  };
-
-  meta = with lib; {
-    description = "Go tool to convert markdown to man pages";
-    license = licenses.mit;
-    homepage = "https://github.com/cpuguy83/go-md2man";
-    maintainers = with maintainers; [offline];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c21d9efd7dd0..36cd9be454ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12872,7 +12872,7 @@ in
 
   mavproxy = python3Packages.callPackage ../applications/science/robotics/mavproxy { };
 
-  go-md2man = callPackage ../development/tools/misc/md2man {};
+  go-md2man = callPackage ../development/tools/misc/go-md2man {};
 
   mage = callPackage ../development/tools/build-managers/mage { };
 
