From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mpvScripts.occivink: make FDOs (Fixed-Output Derivations)
Date: Fri, 03 Mar 2023 12:35:24 +0000
Message-ID: <219349.patch.947f8256a414@nixpkgs.nixlore.dev>
In-Reply-To: <219349@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349/commits/947f8256a41453771c9875640461a108f62f0098
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/occivink.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
index 79c61ad978ec..da723fd9102e 100644
--- a/pkgs/applications/video/mpv/scripts/occivink.nix
+++ b/pkgs/applications/video/mpv/scripts/occivink.nix
@@ -29,17 +29,25 @@ let
         platforms = platforms.all;
         maintainers = with maintainers; [ nicoo ];
       };
+
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
     } p);
 
 in
 {
 
   # Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
-  seekTo = script { n = "seek-to"; meta.description = "Mpv script for seeking to a specific position"; };
+  seekTo = script {
+    n = "seek-to";
+    meta.description = "Mpv script for seeking to a specific position";
+    outputHash = "sha256-3RlbtUivmeoR9TZ6rABiZSd5jd2lFv/8p/4irHMLshs=";
+  };
 
   blacklistExtensions = script {
     n = "blacklist-extensions";
     meta.description = "Automatically remove playlist entries based on their extension.";
+    outputHash = "sha256-qw9lz8ofmvvh23F9aWLxiU4YofY+YflRETu+nxMhvVE=";
   };
 
 }
