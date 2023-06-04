From: "Andrew Baxter" <i@isandrew.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bcachefs-tools: More PATH for mount.bcachefs
Date: Sun, 04 Jun 2023 17:42:33 +0000
Message-ID: <235950.patch.438c3ed2613c@nixpkgs.nixlore.dev>
In-Reply-To: <235950@nixpkgs.nixlore.dev>
References: <235950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235950/commits/438c3ed2613cb8a5db1aedee66ff6058957a5352
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #235877

mount.bcachefs was unable to call head/tail/awk/bcachefs due to missing path elements.  I added the additional packages to the path; I think this is idiomatic.  The changes were tested as an override on my system, but I haven't tested as part of nixpkgs.
---
 pkgs/tools/filesystems/bcachefs-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
index f96ee77d9339..33dc7c3e374e 100644
--- a/pkgs/tools/filesystems/bcachefs-tools/default.nix
+++ b/pkgs/tools/filesystems/bcachefs-tools/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
   postFixup = ''
     ln -s $out/bin/mount.bcachefs.sh $out/bin/mount.bcachefs
     wrapProgram $out/bin/mount.bcachefs.sh \
-      --prefix PATH : ${lib.makeBinPath [ getopt util-linux ]}
+      --prefix PATH : $out/bin:${lib.makeBinPath [ pkgs.getopt pkgs.util-linux pkgs.coreutils pkgs.gawk ]}
   '';
 
   installFlags = [ "PREFIX=${placeholder "out"}" ];
