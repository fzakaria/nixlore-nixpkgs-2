From: "Ben Collins" <collins.ben@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add the released boost 1.78
Date: Wed, 30 Mar 2022 17:46:50 +0000
Message-ID: <166445.patch.aba1df98ee3c@nixpkgs.nixlore.dev>
In-Reply-To: <166445@nixpkgs.nixlore.dev>
References: <166445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166445/commits/aba1df98ee3ce09d122c6632eadf5fbca402dc80
X-GitHub-Login: TheBenCollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.78.nix    | 14 ++++++++++++++
 pkgs/development/libraries/boost/default.nix |  1 +
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/libraries/boost/1.78.nix

diff --git a/pkgs/development/libraries/boost/1.78.nix b/pkgs/development/libraries/boost/1.78.nix
new file mode 100644
index 000000000000..c14aa9252046
--- /dev/null
+++ b/pkgs/development/libraries/boost/1.78.nix
@@ -0,0 +1,14 @@
+{ callPackage, fetchurl, fetchpatch, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  version = "1.78.0";
+
+  src = fetchurl {
+    urls = [
+      "mirror://sourceforge/boost/boost_${builtins.replaceStrings ["."] ["_"] version}.tar.bz2"
+      "https://dl.bintray.com/boostorg/release/${version}/source/boost_${builtins.replaceStrings ["."] ["_"] version}.tar.bz2"
+    ];
+    # SHA256 from http://www.boost.org/users/history/version_1_77_0.html
+    sha256 = "8681f175d4bdb26c52222665793eef08490d7758529330f98d3b29dd0735bccc";
+  };
+})
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
index aeb0878a0d11..60dbc00f67fc 100644
--- a/pkgs/development/libraries/boost/default.nix
+++ b/pkgs/development/libraries/boost/default.nix
@@ -45,4 +45,5 @@ in {
   boost174 = makeBoost ./1.74.nix;
   boost175 = makeBoost ./1.75.nix;
   boost177 = makeBoost ./1.77.nix;
+  boost178 = makeBoost ./1.78.nix;
 }
