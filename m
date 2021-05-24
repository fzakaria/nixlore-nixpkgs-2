From: "alexandre-lavoie" <alexandre.lavoie00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] corsix-th: 0.64 -> 0.65
Date: Mon, 24 May 2021 18:57:43 +0000
Message-ID: <124286.patch.3d269d0fbfbf@nixpkgs.nixlore.dev>
In-Reply-To: <124286@nixpkgs.nixlore.dev>
References: <124286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286/commits/3d269d0fbfbf8c9e63d8c95aad087a1acab13be2
X-GitHub-Login: alexandre-lavoie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/corsix-th/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/corsix-th/default.nix b/pkgs/games/corsix-th/default.nix
index d730aee09f44..6b2f1b6eeabd 100644
--- a/pkgs/games/corsix-th/default.nix
+++ b/pkgs/games/corsix-th/default.nix
@@ -2,16 +2,16 @@
 
 let
   baseName = "corsix-th";
-  version = "0.64";
+  version = "0.65";
   githubSource = fetchFromGitHub {
     owner = "CorsixTH";
     repo = "CorsixTH";
     rev = "v${version}";
-    sha256 = "0chh9cv2kdc39sr0x8hclcyzd8dz2y6grgagqzkvr7j570wa5cqh";
+    sha256 = "0hp7da7b73dpn1h22rw3h8w6aaj9azn18qnp3ap3lrlqhj4fzcb3";
   };
 in
 lib.makeScope newScope (self: with self; {
   corsix-th = callPackage ./corsix-th.nix { inherit baseName version githubSource audioSupport movieSupport freetypeSupport buildDocs enableUnitTests; };
-  # anim-view = callPackage ./anim-view.nix { inherit baseName version githubSource; };
+  anim-view = callPackage ./anim-view.nix { inherit baseName version githubSource; };
   level-edit = callPackage ./level-edit.nix { inherit baseName version githubSource; };
 })
