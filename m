From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traitor: mark as Linux-only
Date: Sun, 10 Jul 2022 03:27:19 +0000
Message-ID: <180918.patch.3d1e82b6cee0@nixpkgs.nixlore.dev>
In-Reply-To: <180918@nixpkgs.nixlore.dev>
References: <180918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180918/commits/3d1e82b6cee04d5f5298c3063910b0870783e93b
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's in the description of the package: "Automatic Linux privilege
escalation".
---
 pkgs/tools/security/traitor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/traitor/default.nix b/pkgs/tools/security/traitor/default.nix
index fd767ca55857..c809a5cbd14d 100644
--- a/pkgs/tools/security/traitor/default.nix
+++ b/pkgs/tools/security/traitor/default.nix
@@ -18,7 +18,6 @@ buildGoModule rec {
   vendorSha256 = null;
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Automatic Linux privilege escalation";
     longDescription = ''
       Automatically exploit low-hanging fruit to pop a root shell. Traitor packages
@@ -26,6 +25,7 @@ buildGoModule rec {
       (including most of GTFOBins) in order to pop a root shell.
     '';
     homepage = "https://github.com/liamg/traitor";
+    platforms = platforms.linux;
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
   };
