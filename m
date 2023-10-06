From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold: 2.1.0 -> 2.2.0
Date: Fri, 06 Oct 2023 04:20:22 +0000
Message-ID: <259306.patch.ff0fdcefc5a3@nixpkgs.nixlore.dev>
In-Reply-To: <259306@nixpkgs.nixlore.dev>
References: <259306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259306/commits/ff0fdcefc5a3eb3991d30f9af684a1a65aae0f12
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/tools/mold/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
index 4ba0bfdd2a7c..abcfa9d97c07 100644
--- a/pkgs/development/tools/mold/default.nix
+++ b/pkgs/development/tools/mold/default.nix
@@ -4,7 +4,6 @@
 , cmake
 , mimalloc
 , ninja
-, openssl
 , zlib
 , testers
 , mold
@@ -13,22 +12,18 @@
 
 stdenv.mkDerivation rec {
   pname = "mold";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "rui314";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-4W6quVSkxS2I6KEy3fVyBTypD0fg4EecgeEVM0Yw58s=";
+    hash = "sha256-ePX80hzzIzSJdGUX96GyxYWcdbXxXyuyNQqj5RDSkKU=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
+  nativeBuildInputs = [ cmake ninja ];
 
   buildInputs = [
-    openssl
     zlib
   ] ++ lib.optionals (!stdenv.isDarwin) [
     mimalloc
