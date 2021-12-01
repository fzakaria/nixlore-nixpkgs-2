From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] restream: Add nc command to wrapper
Date: Wed, 01 Dec 2021 04:12:39 +0000
Message-ID: <148091.patch.30924d82e1be@nixpkgs.nixlore.dev>
In-Reply-To: <148091@nixpkgs.nixlore.dev>
References: <148091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148091/commits/30924d82e1be133b22c3d44c4ad351c3664673cc
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remarkable/restream/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/remarkable/restream/default.nix b/pkgs/applications/misc/remarkable/restream/default.nix
index 45094bdebc99..e39734382c13 100644
--- a/pkgs/applications/misc/remarkable/restream/default.nix
+++ b/pkgs/applications/misc/remarkable/restream/default.nix
@@ -5,6 +5,7 @@
 , ffmpeg-full
 , fetchFromGitHub
 , openssh
+, netcat
 , makeWrapper
 }:
 
@@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     # `ffmpeg-full` is used here to bring in `ffplay`, which is used to display
     # the reMarkable framebuffer
-    wrapProgram "$out/bin/restream" --suffix PATH ":" "${lib.makeBinPath [ ffmpeg-full lz4 openssh ]}"
+    wrapProgram "$out/bin/restream" --suffix PATH ":" "${lib.makeBinPath [ ffmpeg-full lz4 openssh netcat ]}"
   '';
 
   meta = with lib; {
