From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fcitx5-mozc: wrapQtApp for mozc_tool
Date: Fri, 31 Mar 2023 14:04:52 +0000
Message-ID: <224077.patch.e2e0a48ada75@nixpkgs.nixlore.dev>
In-Reply-To: <224077@nixpkgs.nixlore.dev>
References: <224077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224077/commits/e2e0a48ada75b052722fa1233f876f6a543f3e7b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
