From: "JB Gosselin" <1536838+dennajort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Combine `substituteInPlace` on `Makefile`
Date: Thu, 15 Dec 2022 18:39:50 +0000
Message-ID: <206285.patch.788a5c31da62@nixpkgs.nixlore.dev>
In-Reply-To: <206285@nixpkgs.nixlore.dev>
References: <206285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206285/commits/788a5c31da627258a538b1d7feee7ba61b666c3b
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/virtualization/lima/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
index 4025d7e4e48a..92b8de106639 100644
--- a/pkgs/applications/virtualization/lima/default.nix
+++ b/pkgs/applications/virtualization/lima/default.nix
@@ -27,8 +27,9 @@ buildGoModule rec {
 
   # clean fails with read only vendor dir
   postPatch = ''
-    substituteInPlace Makefile --replace 'binaries: clean' 'binaries:'
-    substituteInPlace Makefile --replace 'codesign --entitlements vz.entitlements -s -' 'codesign --force --entitlements vz.entitlements -s -'
+    substituteInPlace Makefile \
+      --replace 'binaries: clean' 'binaries:' \
+      --replace 'codesign --entitlements vz.entitlements -s -' 'codesign --force --entitlements vz.entitlements -s -'
   '';
 
   # It attaches entitlements with codesign and strip removes those,
