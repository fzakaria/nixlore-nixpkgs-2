From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nsis: minor formatting
Date: Tue, 27 Apr 2021 17:36:16 +0000
Message-ID: <120903.patch.4ea0b29e50f3@nixpkgs.nixlore.dev>
In-Reply-To: <120903@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903/commits/4ea0b29e50f31c89c1c8bd7ff615b7385b23dc50
X-GitHub-Login: maisem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nsis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
index cddc8b82f8f9..828bd43f847b 100644
--- a/pkgs/development/tools/nsis/default.nix
+++ b/pkgs/development/tools/nsis/default.nix
@@ -31,11 +31,11 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ sconsPackages.scons_3_1_2 ];
-  buildInputs = [ zlib ] ++ lib.optionals (stdenv.isDarwin) [ libiconv ];
+  buildInputs = [ zlib ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
 
   nsisIncludes = symlinkJoin {
     name = "includes";
-    paths = [zlib.dev] ++ lib.optionals (stdenv.isDarwin) [ libiconv ];
+    paths = [ zlib.dev ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
   };
 
   sconsFlags = [
