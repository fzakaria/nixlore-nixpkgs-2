From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! libopus: 1.3.1 -> 1.4
Date: Sun, 14 May 2023 02:33:19 +0000
Message-ID: <231772.patch.dcfcce73a2e4@nixpkgs.nixlore.dev>
In-Reply-To: <231772@nixpkgs.nixlore.dev>
References: <231772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231772/commits/dcfcce73a2e4b5681caa875722190328395c6cfe
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libopus/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libopus/default.nix b/pkgs/development/libraries/libopus/default.nix
index 67db87410810..7694412efe03 100644
--- a/pkgs/development/libraries/libopus/default.nix
+++ b/pkgs/development/libraries/libopus/default.nix
@@ -32,6 +32,10 @@ stdenv.mkDerivation rec {
     (lib.mesonEnable "docs" false)
   ];
 
+  preBuild = ''
+    patchShebangs meson/get-version.py
+  '';
+
   doCheck = !stdenv.isi686 && !stdenv.isAarch32; # test_unit_LPC_inv_pred_gain fails
 
   meta = with lib; {
