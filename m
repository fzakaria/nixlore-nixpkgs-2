From: "luis de siqueira" <luis@pleme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruby: init at 2.4.4
Date: Fri, 22 Apr 2022 01:00:24 +0000
Message-ID: <169661.patch.f69fce13e860@nixpkgs.nixlore.dev>
In-Reply-To: <169661@nixpkgs.nixlore.dev>
References: <169661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169661/commits/f69fce13e860168242a219dacf0cb412f3b48c68
X-GitHub-Login: drzln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix   | 5 +++++
 pkgs/development/interpreters/ruby/patchsets.nix | 1 +
 pkgs/top-level/all-packages.nix                  | 2 ++
 3 files changed, 8 insertions(+)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index d30a2d2073ea..d64ed6771cc5 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -256,6 +256,11 @@ let
     ) args; in self;
 
 in {
+  ruby_2_4 = generic {
+    version = rubyVersion "2" "4" "4" "";
+    sha256 = "sha256-JU8cGnnkzIFNHnMgvFvdmV3FfghyfTCnZ2ZGGanIrlo=";
+  };
+
   ruby_2_7 = generic {
     version = rubyVersion "2" "7" "6" "";
     sha256 = "042xrdk7hsv4072bayz3f8ffqh61i8zlhvck10nfshllq063n877";
diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
index a0e2b90b0f4a..f30089a0d567 100644
--- a/pkgs/development/interpreters/ruby/patchsets.nix
+++ b/pkgs/development/interpreters/ruby/patchsets.nix
@@ -1,6 +1,7 @@
 { patchSet, useRailsExpress, ops, patchLevel, fetchpatch }:
 
 {
+  "2.4.4" = [];
   "2.7.6" = ops useRailsExpress [
     "${patchSet}/patches/ruby/2.7/head/railsexpress/01-fix-broken-tests-caused-by-ad.patch"
     "${patchSet}/patches/ruby/2.7/head/railsexpress/02-improve-gc-stats.patch"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cfa868fa4b8..ac3e6b52fb1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14407,6 +14407,7 @@ with pkgs;
     inherit (darwin) libiconv libobjc libunwind;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   })
+    ruby_2_4
     ruby_2_7
     ruby_3_0
     ruby_3_1;
@@ -14414,6 +14415,7 @@ with pkgs;
   ruby = ruby_2_7;
   rubyPackages = rubyPackages_2_7;
 
+  rubyPackages_2_4 = recurseIntoAttrs ruby_2_4.gems;
   rubyPackages_2_7 = recurseIntoAttrs ruby_2_7.gems;
   rubyPackages_3_0 = recurseIntoAttrs ruby_3_0.gems;
   rubyPackages_3_1 = recurseIntoAttrs ruby_3_1.gems;
