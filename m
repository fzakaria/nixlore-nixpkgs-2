From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblinphone: disable -Werror
Date: Sat, 10 Jun 2023 12:48:17 +0000
Message-ID: <237033.patch.c39d76e24de1@nixpkgs.nixlore.dev>
In-Reply-To: <237033@nixpkgs.nixlore.dev>
References: <237033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237033/commits/c39d76e24de174d4b30196f6bf9b748f036c196a
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs is not developing this application, so we are in no position to
fix -Werror warnings, they just break things when compilers get updated.
Thus, disable it. This unbreaks Linphone on master.
---
 pkgs/development/libraries/liblinphone/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/liblinphone/default.nix b/pkgs/development/libraries/liblinphone/default.nix
index fe3ddba36b86..c170de14197c 100644
--- a/pkgs/development/libraries/liblinphone/default.nix
+++ b/pkgs/development/libraries/liblinphone/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DENABLE_STATIC=NO" # Do not build static libraries
     "-DENABLE_UNIT_TESTS=NO" # Do not build test executables
+    "-DENABLE_STRICT=NO" # Do not build with -Werror
   ];
 
   buildInputs = [
