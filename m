From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nanomq:_0.14.8_=E2=86=92_0.15.1?=
Date: Sat, 14 Jan 2023 22:14:16 +0000
Message-ID: <210773.patch.eb26a9d07260@nixpkgs.nixlore.dev>
In-Reply-To: <210773@nixpkgs.nixlore.dev>
References: <210773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210773/commits/eb26a9d07260676b8b5b389e188cd23e822f908c
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mqtt/nanomq/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mqtt/nanomq/default.nix b/pkgs/servers/mqtt/nanomq/default.nix
index fcb26a4b6e8e..5091f41b50f2 100644
--- a/pkgs/servers/mqtt/nanomq/default.nix
+++ b/pkgs/servers/mqtt/nanomq/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nanomq";
-  version = "0.14.8";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "emqx";
     repo = "nanomq";
     rev = finalAttrs.version;
-    hash = "sha256-rWLsH01XHtN/UlyOiMFI2UECuxodCkCVR/L72HIfNtY=";
+    hash = "sha256-h4TCorZfg9Sin4CZPRifUkqeg4F2V1DluolerSeREs4=";
     fetchSubmodules = true;
   };
 
@@ -22,6 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ mbedtls sqlite ];
 
   cmakeFlags = [
+    "-DBUILD_NANOMQ_CLI=ON"
     "-DNNG_ENABLE_TLS=ON"
     "-DNNG_ENABLE_SQLITE=ON"
   ];
