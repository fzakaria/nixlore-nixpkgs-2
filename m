From: "Andrew Baxter" <i@isandrew.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] De-qualify packages
Date: Sun, 04 Jun 2023 17:42:34 +0000
Message-ID: <235950.patch.ade5cfc04c21@nixpkgs.nixlore.dev>
In-Reply-To: <235950@nixpkgs.nixlore.dev>
References: <235950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235950/commits/ade5cfc04c217aaff56cac5835c252f21cb96cda
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bcachefs-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
index 33dc7c3e374e..701b651f750d 100644
--- a/pkgs/tools/filesystems/bcachefs-tools/default.nix
+++ b/pkgs/tools/filesystems/bcachefs-tools/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
   postFixup = ''
     ln -s $out/bin/mount.bcachefs.sh $out/bin/mount.bcachefs
     wrapProgram $out/bin/mount.bcachefs.sh \
-      --prefix PATH : $out/bin:${lib.makeBinPath [ pkgs.getopt pkgs.util-linux pkgs.coreutils pkgs.gawk ]}
+      --prefix PATH : $out/bin:${lib.makeBinPath [ getopt util-linux coreutils gawk ]}
   '';
 
   installFlags = [ "PREFIX=${placeholder "out"}" ];
