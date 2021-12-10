From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] helvum: prePatch -> postPatch
Date: Fri, 10 Dec 2021 23:47:55 +0000
Message-ID: <150157.patch.e81875ded2af@nixpkgs.nixlore.dev>
In-Reply-To: <150157@nixpkgs.nixlore.dev>
References: <150157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150157/commits/e81875ded2af9753de4ebee9933f787803ef6249
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/helvum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/helvum/default.nix b/pkgs/applications/audio/helvum/default.nix
index 24652f95a389..30dc359731f5 100644
--- a/pkgs/applications/audio/helvum/default.nix
+++ b/pkgs/applications/audio/helvum/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  prePatch = ''
+  postPatch = ''
     patchShebangs build-aux/cargo.sh
   '';
 
@@ -68,6 +68,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.freedesktop.org/ryuukyu/helvum";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ fufexan ];
-    platforms = lib.platforms.linux;
+    platforms = platforms.linux;
   };
 }
