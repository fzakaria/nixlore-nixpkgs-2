From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zziplib: fix build on darwin
Date: Sun, 21 Jun 2020 16:55:06 +0000
Message-ID: <91241.patch.109439b4341b@nixpkgs.nixlore.dev>
In-Reply-To: <91241@nixpkgs.nixlore.dev>
References: <91241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91241/commits/109439b4341b2587f81b07d90d2f5a22711a8700
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zziplib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/zziplib/default.nix b/pkgs/development/libraries/zziplib/default.nix
index 670a911cb6eb..88dd4ed9aea5 100644
--- a/pkgs/development/libraries/zziplib/default.nix
+++ b/pkgs/development/libraries/zziplib/default.nix
@@ -70,6 +70,11 @@ stdenv.mkDerivation rec {
   doCheck = false;
   checkTarget = "check";
 
+  postInstall =
+    if stdenv.isDarwin
+    then "ln -s $out/lib/libzzip-0.dylib $out/lib/libzzip.dylib"
+    else null;
+
   meta = with stdenv.lib; {
     description = "Library to extract data from files archived in a zip file";
 
