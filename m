From: "DwarfMaster" <luc@dwarfmaster.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix building of emacsWithPackages not findind subdirs.el
Date: Tue, 02 Jun 2020 10:02:51 +0000
Message-ID: <89351.patch.a9eab6d2b962@nixpkgs.nixlore.dev>
In-Reply-To: <89351@nixpkgs.nixlore.dev>
References: <89351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89351/commits/a9eab6d2b96288a705ceca61de5a632c37576f5c
X-GitHub-Login: dwarfmaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/emacs/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index 25f068cd3fa0..1f2fbd8068e7 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -174,7 +174,7 @@ runCommand
 
     mkdir -p $out/share
     # Link icons and desktop files into place
-    for dir in applications icons info man; do
+    for dir in applications icons info man emacs; do
       ln -s $emacs/share/$dir $out/share/$dir
     done
   ''
