From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrscope: Fix ffmpeg package to ffmpeg-full
Date: Sun, 12 Sep 2021 20:27:17 +0000
Message-ID: <137570.patch.f6268a8e315e@nixpkgs.nixlore.dev>
In-Reply-To: <137570@nixpkgs.nixlore.dev>
References: <137570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137570/commits/f6268a8e315e2c9c0a113d6b346917c778264727
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it complains about missing ffplay.

(cherry picked from commit 271b6edba253bba11f331de5c00ec72d84877c62)
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9d2809ba21b..90963ed82c94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22934,7 +22934,9 @@ in
     inherit (gnome2) libgnomeui GConf;
   };
 
-  corrscope = libsForQt5.callPackage ../applications/video/corrscope { };
+  corrscope = libsForQt5.callPackage ../applications/video/corrscope {
+    ffmpeg = ffmpeg-full;
+  };
 
   csa = callPackage ../applications/audio/csa { };
 
