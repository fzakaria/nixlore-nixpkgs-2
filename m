From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustypaste: 0.10.1 -> 0.11.1
Date: Sat, 01 Jul 2023 13:11:12 +0000
Message-ID: <240906.patch.7f83fd6f0e69@nixpkgs.nixlore.dev>
In-Reply-To: <240906@nixpkgs.nixlore.dev>
References: <240906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240906/commits/7f83fd6f0e69d41b373df6c4d9b3dddb836a9680
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/orhun/rustypaste/compare/v0.10.1...v0.11.1

Changelog: https://github.com/orhun/rustypaste/blob/v0.11.1/CHANGELOG.md
---
 pkgs/servers/rustypaste/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/rustypaste/default.nix b/pkgs/servers/rustypaste/default.nix
index 725cf317980e..b7b4e3c4ee6e 100644
--- a/pkgs/servers/rustypaste/default.nix
+++ b/pkgs/servers/rustypaste/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rustypaste";
-  version = "0.10.1";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "orhun";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-WLuMG9gC2kSdyrYa0CNnInjetXph0OL/Jmjskih4tuw=";
+    sha256 = "sha256-5yttOaDsWcRCFBzziOW4H1Nrs7/X/pGFlnPNUQRf+w8=";
   };
 
-  cargoHash = "sha256-A651PTooQjITjxCLKPhnFSCxa27uesTOP8ZbAlRbOUk=";
+  cargoHash = "sha256-8lv0AGcV4LW6r+K0rIZNV0NPhX4j3+wbMw4JeJkNuXw=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices
@@ -20,11 +20,14 @@ rustPlatform.buildRustPackage rec {
   # Some tests need network
   checkFlags = [
     "--skip=paste::tests::test_paste_data"
+    "--skip=server::tests::test_index_with_landing_page_file_not_found"
     "--skip=server::tests::test_upload_file"
     "--skip=server::tests::test_upload_remote_file"
     "--skip=util::tests::test_get_expired_files"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "A minimal file upload/pastebin service";
     homepage = "https://github.com/orhun/rustypaste";
