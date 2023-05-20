From: "alexanderwallau" <alexander.wallau@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bumped Logseq Electron version from 20.3.11 EOl to 23
Date: Sat, 20 May 2023 09:54:11 +0000
Message-ID: <232983.patch.87b417edf9b4@nixpkgs.nixlore.dev>
In-Reply-To: <232983@nixpkgs.nixlore.dev>
References: <232983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232983/commits/87b417edf9b43217e7f7bdb2e6b1f84ed84cd3f8
X-GitHub-Login: alexanderwallau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/logseq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
index 7bb444b3b3e3..65c5141cffe8 100644
--- a/pkgs/applications/misc/logseq/default.nix
+++ b/pkgs/applications/misc/logseq/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , appimageTools
 , makeWrapper
-, electron
+, electron_23
 , git
 , nix-update-script
 }:
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     # set the env "LOCAL_GIT_DIRECTORY" for dugite so that we can use the git in nixpkgs
-    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+    makeWrapper ${electron_23}/bin/electron $out/bin/${pname} \
       --set "LOCAL_GIT_DIRECTORY" ${git} \
       --add-flags $out/share/${pname}/resources/app \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
