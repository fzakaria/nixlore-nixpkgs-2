From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobang: fix darwin build
Date: Sun, 03 Oct 2021 17:24:42 +0000
Message-ID: <140400.patch.ebebfb4bf0ec@nixpkgs.nixlore.dev>
In-Reply-To: <140400@nixpkgs.nixlore.dev>
References: <140400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140400/commits/ebebfb4bf0ec3ef0590021cdf598cb0c110b74d9
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/database/gobang/default.nix | 15 ++++++++++++++-
 pkgs/top-level/all-packages.nix                   |  4 +++-
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/gobang/default.nix b/pkgs/development/tools/database/gobang/default.nix
index dc861337c252..b3611169996c 100644
--- a/pkgs/development/tools/database/gobang/default.nix
+++ b/pkgs/development/tools/database/gobang/default.nix
@@ -1,4 +1,11 @@
-{ lib, rustPlatform, fetchFromGitHub }:
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, stdenv
+, CoreFoundation
+, Security
+, SystemConfiguration
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "gobang";
@@ -13,6 +20,12 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-Tiefet5gLpiuYY6Scg5fjnaPiZfVl5Gy2oZFdhgNRxY=";
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    CoreFoundation
+    Security
+    SystemConfiguration
+  ];
+
   meta = with lib; {
     description = "A cross-platform TUI database management tool written in Rust";
     homepage = "https://github.com/tako8ki/gobang";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9538749c5fa4..61d09f96e9d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11796,7 +11796,9 @@ with pkgs;
 
   go-junit-report = callPackage ../development/tools/go-junit-report { };
 
-  gobang = callPackage ../development/tools/database/gobang { };
+  gobang = callPackage ../development/tools/database/gobang {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security SystemConfiguration;
+  };
 
   gogetdoc = callPackage ../development/tools/gogetdoc { };
 
