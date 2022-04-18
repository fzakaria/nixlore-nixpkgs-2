From: "ElXreno" <elxreno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: Add gst-libav dependency
Date: Mon, 18 Apr 2022 15:58:15 +0000
Message-ID: <169215.patch.f5eaaf531086@nixpkgs.nixlore.dev>
In-Reply-To: <169215@nixpkgs.nixlore.dev>
References: <169215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169215/commits/f5eaaf531086d7e28d3c2b22949e103e39b0f168
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strawberry cannot play ALAC files, adding the gst-libav dependency fixes this.
---
 pkgs/applications/audio/strawberry/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index ee77144104c2..1ea01353f80a 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -72,6 +72,7 @@ mkDerivation rec {
   ] ++ lib.optionals withGstreamer (with gst_all_1; [
     glib-networking
     gstreamer
+    gst-libav
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
