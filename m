From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.elementary-music: 7.0.0 -> 7.0.1
Date: Sun, 11 Dec 2022 10:21:27 +0000
Message-ID: <205614.patch.5be184c0e68e@nixpkgs.nixlore.dev>
In-Reply-To: <205614@nixpkgs.nixlore.dev>
References: <205614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205614/commits/5be184c0e68e9dde031e327a4bbcb2cd3ba609db
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d7139d83cdfe8cd1f703831a9fc0d8a9947d163)
---
 .../apps/elementary-music/default.nix         | 32 ++-----------------
 1 file changed, 2 insertions(+), 30 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-music/default.nix b/pkgs/desktops/pantheon/apps/elementary-music/default.nix
index 0a59e4559b8b..dbc96fe02de4 100644
--- a/pkgs/desktops/pantheon/apps/elementary-music/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-music/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , nix-update-script
 , meson
 , ninja
@@ -19,42 +18,15 @@
 
 stdenv.mkDerivation rec {
   pname = "elementary-music";
-  version = "7.0.0";
+  version = "7.0.1";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "music";
     rev = version;
-    sha256 = "sha256-fZbOjZd6udJWM+jWXCmGwt6cyl/lXPsgM9XeTScbqts=";
+    sha256 = "sha256-PttmC1Z3rX2XWCECc320HMs692hSBsxkmnh1Q8a/Mg8=";
   };
 
-  patches = [
-    # Use file basename for fallback audio object title
-    # https://github.com/elementary/music/pull/710
-    (fetchpatch {
-      url = "https://github.com/elementary/music/commit/97a437edc7652e0b85b7d3c6fd87089c14ec02e2.patch";
-      sha256 = "sha256-VmK5dKfSKWAIxfaKXsC8tjg6Pqq1XSGxJDQOZWJX92w=";
-    })
-    # Skip invalid files instead of stopping playback
-    # https://github.com/elementary/music/pull/711
-    (fetchpatch {
-      url = "https://github.com/elementary/music/commit/88f332197d2131daeff3306ec2a484a28fa4db21.patch";
-      sha256 = "sha256-Zga0UmL1PAq4P58IjOuEiXGGn187a0/LHbXXze4sSpY=";
-    })
-    # Enable the NEXT button if repeat mode is set to ALL or ONE
-    # https://github.com/elementary/music/pull/712
-    (fetchpatch {
-      url = "https://github.com/elementary/music/commit/3249e3ca247dfd5ff6b14f4feeeeed63b435bcb8.patch";
-      sha256 = "sha256-nx/nlSSRxu4wy8QG5yYBi0BdRoUmnyry7mwzuk5NJxU=";
-    })
-    # Hard code GTK styles
-    # https://github.com/elementary/music/pull/723
-    (fetchpatch {
-      url = "https://github.com/elementary/music/commit/4e22268d38574e56eb3b42ae201c99cc98b510db.patch";
-      sha256 = "sha256-DZds7pg0vYL9vga+tP7KJHcjQTmdKHS+D+q/2aYfMmk=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
