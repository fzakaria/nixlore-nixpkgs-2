From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boost: apply upstream fix for boost::phoenix ODR violation found in 1.81-1.83
Date: Mon, 11 Sep 2023 16:03:25 +0000
Message-ID: <254578.patch.35381f386b37@nixpkgs.nixlore.dev>
In-Reply-To: <254578@nixpkgs.nixlore.dev>
References: <254578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254578/commits/35381f386b3783b2e0077637ea77a7e46838e9a8
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.81.nix | 9 +++++++++
 pkgs/development/libraries/boost/1.82.nix | 9 +++++++++
 pkgs/development/libraries/boost/1.83.nix | 9 +++++++++
 3 files changed, 27 insertions(+)

diff --git a/pkgs/development/libraries/boost/1.81.nix b/pkgs/development/libraries/boost/1.81.nix
index 2376255303e2..aee5c606d2b7 100644
--- a/pkgs/development/libraries/boost/1.81.nix
+++ b/pkgs/development/libraries/boost/1.81.nix
@@ -11,4 +11,13 @@ callPackage ./generic.nix (args // rec {
     # SHA256 from http://www.boost.org/users/history/version_1_81_0.html
     sha256 = "71feeed900fbccca04a3b4f2f84a7c217186f28a940ed8b7ed4725986baf99fa";
   };
+
+  patches = [
+    (fetchpatch {
+      name = "avoid-phoenix-odr.patch";
+      url = "https://github.com/boostorg/phoenix/commit/665047aac26ad4d96b266d87504b3a88ad21b37e.diff";
+      hash = "sha256-JUK5iMnInNJw/5ybHTO2gsOOYgcGKAkhA4LyL3RDRn0=";
+      stripLen = 1;
+    })
+  ];
 })
diff --git a/pkgs/development/libraries/boost/1.82.nix b/pkgs/development/libraries/boost/1.82.nix
index 193d07ef7562..2f1663cbfecb 100644
--- a/pkgs/development/libraries/boost/1.82.nix
+++ b/pkgs/development/libraries/boost/1.82.nix
@@ -11,4 +11,13 @@ callPackage ./generic.nix (args // rec {
     # SHA256 from http://www.boost.org/users/history/version_1_82_0.html
     sha256 = "a6e1ab9b0860e6a2881dd7b21fe9f737a095e5f33a3a874afc6a345228597ee6";
   };
+
+  patches = [
+    (fetchpatch {
+      name = "avoid-phoenix-odr.patch";
+      url = "https://github.com/boostorg/phoenix/commit/665047aac26ad4d96b266d87504b3a88ad21b37e.diff";
+      hash = "sha256-JUK5iMnInNJw/5ybHTO2gsOOYgcGKAkhA4LyL3RDRn0=";
+      stripLen = 1;
+    })
+  ];
 })
diff --git a/pkgs/development/libraries/boost/1.83.nix b/pkgs/development/libraries/boost/1.83.nix
index df5c5a5bbd31..ecf79aceaf43 100644
--- a/pkgs/development/libraries/boost/1.83.nix
+++ b/pkgs/development/libraries/boost/1.83.nix
@@ -11,4 +11,13 @@ callPackage ./generic.nix (args // rec {
     # SHA256 from http://www.boost.org/users/history/version_1_83_0.html
     sha256 = "6478edfe2f3305127cffe8caf73ea0176c53769f4bf1585be237eb30798c3b8e";
   };
+
+  patches = [
+    (fetchpatch {
+      name = "avoid-phoenix-odr.patch";
+      url = "https://github.com/boostorg/phoenix/commit/665047aac26ad4d96b266d87504b3a88ad21b37e.diff";
+      hash = "sha256-JUK5iMnInNJw/5ybHTO2gsOOYgcGKAkhA4LyL3RDRn0=";
+      stripLen = 1;
+    })
+  ];
 })
