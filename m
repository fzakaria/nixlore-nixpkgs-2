From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-mpv-shim: fix build
Date: Mon, 07 Aug 2023 19:54:30 +0000
Message-ID: <247805.patch.0d17d05ecaea@nixpkgs.nixlore.dev>
In-Reply-To: <247805@nixpkgs.nixlore.dev>
References: <247805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247805/commits/0d17d05ecaeab578a7cf988ae2ffad80c63989f1
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/jellyfin-mpv-shim/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
index 81bfbe4a39b0..6ff0ed074b42 100644
--- a/pkgs/applications/video/jellyfin-mpv-shim/default.nix
+++ b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
@@ -58,6 +58,8 @@ buildPythonApplication rec {
   '';
 
   postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"python-mpv"' '"mpv"'
     substituteInPlace jellyfin_mpv_shim/conf.py \
       --replace "check_updates: bool = True" "check_updates: bool = False" \
       --replace "notify_updates: bool = True" "notify_updates: bool = False"
