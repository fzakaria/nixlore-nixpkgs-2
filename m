From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] signalbackup-tools: fix build on Darwin systems
Date: Mon, 06 Feb 2023 21:53:06 +0000
Message-ID: <215006.patch.2fbc73fa6378@nixpkgs.nixlore.dev>
In-Reply-To: <215006@nixpkgs.nixlore.dev>
References: <215006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215006/commits/2fbc73fa63788a557108f8a0c5404e39d107228e
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../signalbackup-tools/default.nix                 | 14 ++++++++++++--
 pkgs/top-level/all-packages.nix                    |  4 +++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
index 007573185558..72ebbbf8f0ac 100644
--- a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
@@ -1,6 +1,16 @@
-{ lib, stdenv, fetchFromGitHub, openssl, sqlite }:
+{ lib, stdenv, overrideCC, clang_14, Libsystem, fetchFromGitHub, openssl, sqlite }:
 
-stdenv.mkDerivation rec {
+let
+  # Package requires newer version of Clang than the one provided in `stdenv`.
+  # Override is taken from `../../../../os-specific/darwin/apple-sdk-11.0/default.nix` and is
+  # required for package to build on `x86_64-darwin`.
+  clang = clang_14.override {
+    bintools = stdenv.cc.bintools.override { libc = Libsystem; };
+    libc = Libsystem;
+  };
+in
+
+(if stdenv.isDarwin then overrideCC stdenv clang else stdenv).mkDerivation rec {
   pname = "signalbackup-tools";
   version = "20230206";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87e276ffbf1c..a391a6b28ede 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11836,7 +11836,9 @@ with pkgs;
 
   sigil = libsForQt5.callPackage ../applications/editors/sigil { };
 
-  signalbackup-tools = darwin.apple_sdk_11_0.callPackage ../applications/networking/instant-messengers/signalbackup-tools { };
+  signalbackup-tools = darwin.apple_sdk_11_0.callPackage
+    ../applications/networking/instant-messengers/signalbackup-tools
+    { inherit (darwin.apple_sdk_11_0) Libsystem; };
 
   signald = callPackage ../applications/networking/instant-messengers/signald { };
 
