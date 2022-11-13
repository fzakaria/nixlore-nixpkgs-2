From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxkit: fix build on darwin
Date: Sun, 13 Nov 2022 02:13:52 +0000
Message-ID: <200969.patch.73cf69dab191@nixpkgs.nixlore.dev>
In-Reply-To: <200969@nixpkgs.nixlore.dev>
References: <200969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200969/commits/73cf69dab19114549ec78816daba8eb9a2f8da1b
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/linuxkit/default.nix | 14 ++++++++++++--
 pkgs/top-level/all-packages.nix                  |  2 +-
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/linuxkit/default.nix b/pkgs/development/tools/misc/linuxkit/default.nix
index 13944ad0222b..f5aa874d6d5e 100644
--- a/pkgs/development/tools/misc/linuxkit/default.nix
+++ b/pkgs/development/tools/misc/linuxkit/default.nix
@@ -1,4 +1,14 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, git, Virtualization, testers, linuxkit }:
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+, git
+, Cocoa
+, Virtualization
+, testers
+, linuxkit
+,
+}:
 
 buildGoModule rec {
   pname = "linuxkit";
@@ -15,7 +25,7 @@ buildGoModule rec {
 
   modRoot = "./src/cmd/linuxkit";
 
-  buildInputs = lib.optionals stdenv.isDarwin [ Virtualization ];
+  buildInputs = lib.optionals stdenv.isDarwin [ Cocoa Virtualization ];
 
   ldflags = [
     "-s"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca70b17907ee..49a4332388b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17322,7 +17322,7 @@ with pkgs;
   libwhich = callPackage ../development/tools/misc/libwhich { };
 
   linuxkit = callPackage ../development/tools/misc/linuxkit {
-    inherit (darwin.apple_sdk_11_0.frameworks) Virtualization;
+    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa Virtualization;
   };
 
   lit = callPackage ../development/tools/misc/lit { };
