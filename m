From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fcitx5-mozc: wrapQtApp for mozc_tool
Date: Fri, 07 Apr 2023 22:17:58 +0000
Message-ID: <225232.patch.25e529028dc3@nixpkgs.nixlore.dev>
In-Reply-To: <225232@nixpkgs.nixlore.dev>
References: <225232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225232/commits/25e529028dc345ec792f76373171ba199dcc1acd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2e0a48ada75b052722fa1233f876f6a543f3e7b)
---
 pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
index ac85bb2c40e9..9a3860ec2b57 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
@@ -103,6 +103,10 @@ in clangStdenv.mkDerivation rec {
     ../scripts/install_fcitx5
   '';
 
+  preFixup = ''
+    wrapQtApp $out/lib/mozc/mozc_tool
+  '';
+
   meta = with lib; {
     description = "Fcitx5 Module of A Japanese Input Method for Chromium OS, Windows, Mac and Linux (the Open Source Edition of Google Japanese Input)";
     homepage = "https://github.com/fcitx/mozc";
