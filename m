From: "Nathan Ruiz" <nathanruiz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use openssl_1_1 for snowsql
Date: Fri, 17 Feb 2023 02:29:54 +0000
Message-ID: <216733.patch.f8b82c1df78b@nixpkgs.nixlore.dev>
In-Reply-To: <216733@nixpkgs.nixlore.dev>
References: <216733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216733/commits/f8b82c1df78b9493914b1173d387d16674a10c6f
X-GitHub-Login: nathanruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/snowsql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/snowsql/default.nix b/pkgs/applications/misc/snowsql/default.nix
index 90aab7987b38..f8ba237d24b0 100644
--- a/pkgs/applications/misc/snowsql/default.nix
+++ b/pkgs/applications/misc/snowsql/default.nix
@@ -4,7 +4,7 @@
 , rpmextract
 , patchelf
 , makeWrapper
-, openssl
+, openssl_1_1
 }:
 
 stdenv.mkDerivation rec {
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ rpmextract makeWrapper ];
 
-  libPath = lib.makeLibraryPath [ openssl ];
+  libPath = lib.makeLibraryPath [ openssl_1_1 ];
 
   buildCommand = ''
     mkdir -p $out/bin/
