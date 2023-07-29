From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uxplay: use `finalAttrs` pattern
Date: Sat, 29 Jul 2023 06:45:10 +0000
Message-ID: <246004.patch.7866fdab140a@nixpkgs.nixlore.dev>
In-Reply-To: <246004@nixpkgs.nixlore.dev>
References: <246004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246004/commits/7866fdab140ab9f228c640336ae8d7544e0806a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/uxplay/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/uxplay/default.nix b/pkgs/servers/uxplay/default.nix
index 67331edd6062..707ed4999023 100644
--- a/pkgs/servers/uxplay/default.nix
+++ b/pkgs/servers/uxplay/default.nix
@@ -11,15 +11,15 @@
 , gst_all_1
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "uxplay";
   version = "1.65.3";
 
   src = fetchFromGitHub {
     owner = "FDH2";
     repo = "UxPlay";
-    rev = "v${version}";
-    sha256 = "sha256-ghimxgukQHBc0yVSpttF5lEVE6BTf9OL7RWmR5izxCo=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ghimxgukQHBc0yVSpttF5lEVE6BTf9OL7RWmR5izxCo=";
   };
 
   postPatch = ''
@@ -47,11 +47,11 @@ stdenv.mkDerivation rec {
     gst_all_1.gst-libav
   ];
 
-  meta = with lib; {
-    homepage = "https://github.com/FDH2/UxPlay";
+  meta = {
     description = "AirPlay Unix mirroring server";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ azuwis ];
-    platforms = platforms.unix;
+    homepage = "https://github.com/FDH2/UxPlay";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.azuwis ];
+    platforms = lib.platforms.unix;
   };
-}
+})
