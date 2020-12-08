From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerbera: revert fmt to supported version
Date: Tue, 08 Dec 2020 21:43:42 +0000
Message-ID: <106387.patch.7cfe87b8319b@nixpkgs.nixlore.dev>
In-Reply-To: <106387@nixpkgs.nixlore.dev>
References: <106387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106387/commits/7cfe87b8319b9ed179f77046d78007a2361baba7
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 4 ++++
 pkgs/servers/gerbera/default.nix           | 4 ++--
 pkgs/top-level/all-packages.nix            | 2 +-
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 8eac88df796c..1a93c2bcf674 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -45,4 +45,8 @@ in
     version = "7.1.3";
     sha256 = "08hyv73qp2ndbs0isk8pspsphdzz5qh8czl3wgyxy3mmif9xdg29";
   };
+  fmt_7_0_1 = generic {
+    version = "7.0.1";
+    sha256 = "1xxl3yjv38n8i6lify467qlhlas0yzpyl9y22fzayxq6famdry95";
+  };
 }
diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
index c3f36a75923e..72fe1ab2ce53 100644
--- a/pkgs/servers/gerbera/default.nix
+++ b/pkgs/servers/gerbera/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub
 , cmake, pkg-config
 # required
-, libupnp, libuuid, pugixml, libiconv, sqlite, zlib, spdlog, fmt
+, libupnp, libuuid, pugixml, libiconv, sqlite, zlib, spdlog, fmt_7_0
 , pkgs
 # options
 , enableDuktape ? true
@@ -48,7 +48,7 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config ];
 
   buildInputs = [
-    libupnp libuuid pugixml libiconv sqlite zlib fmt.dev
+    libupnp libuuid pugixml libiconv sqlite zlib fmt_7_0.dev
     spdlog
   ]
   ++ optionals enableDuktape [ pkgs.duktape ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8505664d1a80..17aae40f51b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12849,7 +12849,7 @@ in
 
   flyway = callPackage ../development/tools/flyway { };
 
-  inherit (callPackages ../development/libraries/fmt { }) fmt_7;
+  inherit (callPackages ../development/libraries/fmt { }) fmt_7 fmt_7_0_1;
 
   fmt = fmt_7;
 
