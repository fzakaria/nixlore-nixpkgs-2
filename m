From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-workspace: fix app_id by moving bin/.plasmashell-wrapped to
Date: Thu, 23 Sep 2021 19:12:16 +0000
Message-ID: <139213.patch.50b663f754d8@nixpkgs.nixlore.dev>
In-Reply-To: <139213@nixpkgs.nixlore.dev>
References: <139213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139213/commits/50b663f754d86eee637d0c638ad683ce42b55b98
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bin/plasmashell.wrapped

Closes #118650
---
 pkgs/desktops/plasma-5/plasma-workspace/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
index b65bc7df8ed8..58ad26bf85a8 100644
--- a/pkgs/desktops/plasma-5/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
@@ -59,6 +59,14 @@ mkDerivation {
       --replace 'query_qmake(QtBinariesDir QT_INSTALL_BINS)' 'set(QtBinariesDir "${lib.getBin qttools}/bin")'
   '';
 
+  # Otherwise app_id is plasmashell-wrapped instead of plasmashell
+  # See https://github.com/NixOS/nixpkgs/issues/118650
+  postFixup = ''
+    mv $out/bin/.plasmashell-wrapped $out/bin/.plasmashell.wrapped
+    substituteInPlace $out/bin/plasmashell \
+      --replace .plasmashell-wrapped"" ".plasmashell.wrapped"
+  '';
+
   NIX_CFLAGS_COMPILE = [
     ''-DNIXPKGS_XMESSAGE="${getBin xmessage}/bin/xmessage"''
     ''-DNIXPKGS_XRDB="${getBin xrdb}/bin/xrdb"''
