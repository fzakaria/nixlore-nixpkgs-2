From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whereami: fix darwin dylib name
Date: Wed, 28 Jun 2023 01:36:38 +0000
Message-ID: <240239.patch.fc6c2bb4d242@nixpkgs.nixlore.dev>
In-Reply-To: <240239@nixpkgs.nixlore.dev>
References: <240239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240239/commits/fc6c2bb4d242f07f3d94657f2bfd2f14bae1188b
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/whereami/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/whereami/default.nix b/pkgs/development/libraries/whereami/default.nix
index 8bda2ef46dcf..26908d2b1084 100644
--- a/pkgs/development/libraries/whereami/default.nix
+++ b/pkgs/development/libraries/whereami/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fixDarwinDylibNames
 }:
 let
   libExt = stdenv.hostPlatform.extensions.sharedLibrary;
@@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
     sha256 = "XhRqW0wdXzlmyBf1cjqtQvztuyV4buxVl19Q0uyEOhk=";
   };
 
+  nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+
   makeFlags = [
     "-C_gnu-make"
     "build-library"
