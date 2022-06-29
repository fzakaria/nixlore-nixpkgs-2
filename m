From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] colima: define all ldflags in preConfigure
Date: Wed, 29 Jun 2022 06:23:15 +0000
Message-ID: <179522.patch.192db97d60ce@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/192db97d60ce62c475b75dcd35b442def4f3933a
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Atemu <Atemu@users.noreply.github.com>
---
 pkgs/applications/virtualization/colima/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 7213e60f5ca9..7f4fd63dcfab 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -30,14 +30,9 @@ buildGoModule rec {
 
   CGO_ENABLED = 1;
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/abiosoft/colima/config.appVersion=${version}"
-  ];
-
-  preBuild = ''
-    ldflags+=" -X github.com/abiosoft/colima/config.revision=$(cat .git-revision)"
+  preConfigure = ''
+    ldflags="-s -w -X github.com/abiosoft/colima/config.appVersion=${version} \
+    -X github.com/abiosoft/colima/config.revision=$(cat .git-revision)"
   '';
 
   subPackages = [ "cmd/colima" ];
