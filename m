From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] TMP attempt to debug libarchive tests on ofborg
Date: Sat, 30 Apr 2022 11:17:54 +0000
Message-ID: <171016.patch.116b5fe05ee2@nixpkgs.nixlore.dev>
In-Reply-To: <171016@nixpkgs.nixlore.dev>
References: <171016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171016/commits/116b5fe05ee29035143e8a96cfa822678f7d37de
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libarchive/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
index 76e5a32316d8..4a922c754a3c 100644
--- a/pkgs/development/libraries/libarchive/default.nix
+++ b/pkgs/development/libraries/libarchive/default.nix
@@ -84,6 +84,10 @@ stdenv.mkDerivation rec {
 
   # https://github.com/libarchive/libarchive/issues/1475
   doCheck = !stdenv.hostPlatform.isMusl;
+  checkPhase = ''
+    make check || cat bsdcpio_test*
+    false
+  '';
 
   preFixup = ''
     sed -i $lib/lib/libarchive.la \
