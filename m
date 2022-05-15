From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomacs: mark broken on darwin
Date: Sun, 15 May 2022 21:05:39 +0000
Message-ID: <173194.patch.05dee02f92e5@nixpkgs.nixlore.dev>
In-Reply-To: <173194@nixpkgs.nixlore.dev>
References: <173194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173194/commits/05dee02f92e50112ed1b59e0ad88c158d9cdcf52
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already broken for a few years and nobody complained yet,
so just gonna make it clear that it's broken.
---
 pkgs/applications/graphics/nomacs/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/nomacs/default.nix b/pkgs/applications/graphics/nomacs/default.nix
index 29b049ac55be..7c909de9f84c 100644
--- a/pkgs/applications/graphics/nomacs/default.nix
+++ b/pkgs/applications/graphics/nomacs/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ stdenv
+, lib
 , mkDerivation
 , fetchFromGitHub
 , fetchpatch
@@ -67,5 +68,7 @@ mkDerivation rec {
     maintainers = with lib.maintainers; [ mindavi ];
     license = licenses.gpl3Plus;
     inherit (qtbase.meta) platforms;
+    # Broken on hydra since 2020-08-15: https://hydra.nixos.org/build/125495291 (bump from 3.16 to 3.17 prerelease)
+    broken = stdenv.isDarwin;
   };
 }
