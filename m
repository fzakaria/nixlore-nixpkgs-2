From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] lightdm: fix cross-compilation
Date: Sun, 19 Jun 2022 15:21:24 +0000
Message-ID: <178255.patch.a6bf18e223ea@nixpkgs.nixlore.dev>
In-Reply-To: <178255@nixpkgs.nixlore.dev>
References: <178255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178255/commits/a6bf18e223eaa714e28c6853b18a0ae9ec2dd031
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/lightdm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/display-managers/lightdm/default.nix b/pkgs/applications/display-managers/lightdm/default.nix
index 8365ac3b5a22..f2a065d7710a 100644
--- a/pkgs/applications/display-managers/lightdm/default.nix
+++ b/pkgs/applications/display-managers/lightdm/default.nix
@@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
       --replace "which" "${buildPackages.busybox}/bin/which"
 
     substituteInPlace src/shared-data-manager.c \
-      --replace /bin/rm ${busybox}/bin/rm
+      --replace /bin/rm ${buildPackages.busybox}/bin/rm
   '';
 
   postInstall = ''
