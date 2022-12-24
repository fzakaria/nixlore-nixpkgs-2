From: "helmi.nour" <helmiinour@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] addressing PR comments
Date: Sat, 24 Dec 2022 03:21:37 +0000
Message-ID: <207509.patch.28829fb8ae36@nixpkgs.nixlore.dev>
In-Reply-To: <207509@nixpkgs.nixlore.dev>
References: <207509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207509/commits/28829fb8ae3685a3771e93ab79b6147452780a96
X-GitHub-Login: NRHelmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xteve/default.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/xteve/default.nix b/pkgs/servers/xteve/default.nix
index d3ede4e3ec46..5288181d942b 100644
--- a/pkgs/servers/xteve/default.nix
+++ b/pkgs/servers/xteve/default.nix
@@ -1,28 +1,22 @@
 { lib, buildGoModule, fetchFromGitHub }:
 
-let
-  owner = "xteve-project";
-  repo  = "xTeVe";
-  version = "2.2.0.200";
-
-in buildGoModule rec {
+buildGoModule rec {
   pname = "xteve";
-  inherit version;
+  version = "2.2.0.200";
 
   src = fetchFromGitHub {
-    inherit owner repo;
+    owner = "xteve-project";
+    repo = "xTeVe";
     rev = version;
-    sha256 = "sha256-hD4GudSkGZO41nR/CgcMg/SqKjpAO1yJDkfwa8AUges=";
+    hash = "sha256-hD4GudSkGZO41nR/CgcMg/SqKjpAO1yJDkfwa8AUges=";
   };
 
   vendorSha256 = "sha256-oPkSWpqNozfSFLIFsJ+e2pOL6CcR91YHbqibEVF2aSk=";
 
   meta = with lib; {
-    description = ''
-      M3U Proxy for Plex DVR and Emby Live TV.
-    '';
+    description = "M3U Proxy for Plex DVR and Emby Live TV";
     homepage = "https://github.com/xteve-project/xTeVe";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ nrhelmi AndersonTorres ];
   };
 }
