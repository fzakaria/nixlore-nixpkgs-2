From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/orca-c/default.nix
Date: Fri, 18 Feb 2022 12:24:30 +0000
Message-ID: <160612.patch.2dff120cc1e6@nixpkgs.nixlore.dev>
In-Reply-To: <160612@nixpkgs.nixlore.dev>
References: <160612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160612/commits/2dff120cc1e65ea08a65a223626a465255c90563
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/orca-c/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/orca-c/default.nix b/pkgs/applications/audio/orca-c/default.nix
index 3b66ee22b36b..be40def26441 100644
--- a/pkgs/applications/audio/orca-c/default.nix
+++ b/pkgs/applications/audio/orca-c/default.nix
@@ -13,8 +13,9 @@ stdenv.mkDerivation {
 
   postPatch = ''
     patchShebangs tool
-    sed -i 's@ncurses_dir=.*@ncurses_dir="${ncurses}"@' tool
-    sed -i 's@portmidi_dir=.*@portmidi_dir="${portmidi}"@' tool
+    sed -i tool \
+      -e 's@ncurses_dir=.*@ncurses_dir="${ncurses}"@' \
+      -e 's@portmidi_dir=.*@portmidi_dir="${portmidi}"@' tool
   '';
 
   installPhase = ''
