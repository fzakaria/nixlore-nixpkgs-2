From: "Hunter Jones" <hjones2199@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost: add version 1.76
Date: Thu, 22 Apr 2021 03:26:54 +0000
Message-ID: <120132.patch.44c8bb8624ad@nixpkgs.nixlore.dev>
In-Reply-To: <120132@nixpkgs.nixlore.dev>
References: <120132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120132/commits/44c8bb8624adaceaeb48a28a5024777d892204ee
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.76.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix           |  3 ++-
 2 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/boost/1.76.nix

diff --git a/pkgs/development/libraries/boost/1.76.nix b/pkgs/development/libraries/boost/1.76.nix
new file mode 100644
index 000000000000..fc739a7f6151
--- /dev/null
+++ b/pkgs/development/libraries/boost/1.76.nix
@@ -0,0 +1,14 @@
+{ callPackage, fetchurl, fetchpatch, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  version = "1.76.0";
+
+  src = fetchurl {
+    urls = [
+      "mirror://sourceforge/boost/boost_1_76_0.tar.bz2"
+      "https://dl.bintray.com/boostorg/release/1.76.0/source/boost_1_76_0.tar.bz2"
+    ];
+    # SHA256 from http://www.boost.org/users/history/version_1_76_0.html
+    sha256 = "f0397ba6e982c4450f27bf32a2a83292aba035b827a5623a14636ea583318c41";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d6ba1556197d..4030264c0c0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13868,7 +13868,8 @@ in
   boost173 = callPackage ../development/libraries/boost/1.73.nix { };
   boost174 = callPackage ../development/libraries/boost/1.74.nix { };
   boost175 = callPackage ../development/libraries/boost/1.75.nix { };
-  boost17x = boost175;
+  boost176 = callPackage ../development/libraries/boost/1.76.nix { };
+  boost17x = boost176;
   boost = boost16x;
 
   boost_process = callPackage ../development/libraries/boost-process { };
