From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skhd: 0.3.5 -> 0.3.9
Date: Tue, 06 Jun 2023 02:39:27 +0000
Message-ID: <236188.patch.844c40b489a6@nixpkgs.nixlore.dev>
In-Reply-To: <236188@nixpkgs.nixlore.dev>
References: <236188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236188/commits/844c40b489a65de7e107fdeee7f15f36afedf9e1
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/skhd/default.nix | 16 ++++++++++++----
 pkgs/top-level/all-packages.nix          |  5 ++++-
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/darwin/skhd/default.nix b/pkgs/os-specific/darwin/skhd/default.nix
index ad33cf713d0c..c38ebbd8535a 100644
--- a/pkgs/os-specific/darwin/skhd/default.nix
+++ b/pkgs/os-specific/darwin/skhd/default.nix
@@ -1,17 +1,25 @@
-{ lib, stdenv, fetchFromGitHub, Carbon }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, Cocoa
+, CoreFoundation
+}:
 
 stdenv.mkDerivation rec {
   pname = "skhd";
-  version = "0.3.5";
+  version = "0.3.9";
 
   src = fetchFromGitHub {
     owner = "koekeishiya";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0x099979kgpim18r0vi9vd821qnv0rl3rkj0nd1nx3wljxgf7mrg";
+    sha256 = "sha256-fnkWws/g4BdHKDRhqoCpdPFUavOHdk8R7h7H1dAdAYI=";
   };
 
-  buildInputs = [ Carbon ];
+  buildInputs = [
+    Cocoa
+    CoreFoundation
+  ];
 
   makeFlags = [ "BUILD_PATH=$(out)/bin" ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9409e670c18a..df667af369a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3714,7 +3714,10 @@ with pkgs;
   reattach-to-user-namespace = callPackage ../os-specific/darwin/reattach-to-user-namespace { };
 
   skhd = callPackage ../os-specific/darwin/skhd {
-    inherit (darwin.apple_sdk.frameworks) Carbon;
+    inherit (darwin.apple_sdk.frameworks)
+      Cocoa
+      CoreFoundation
+    ;
   };
 
   qes = callPackage ../os-specific/darwin/qes {
