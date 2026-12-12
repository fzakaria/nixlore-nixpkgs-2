From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rofi-vpn: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:57:44 +0000
Message-ID: <601577.patch.9c1e884c2326@nixpkgs.nixlore.dev>
In-Reply-To: <601577@nixpkgs.nixlore.dev>
References: <601577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601577/commits/9c1e884c232697e6494ff128949e4b09f4a0bb00
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-vpn/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ro/rofi-vpn/package.nix b/pkgs/by-name/ro/rofi-vpn/package.nix
index 5e4b46c07ccd..5e53da0229fd 100644
--- a/pkgs/by-name/ro/rofi-vpn/package.nix
+++ b/pkgs/by-name/ro/rofi-vpn/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
+  bashNonInteractive,
   makeWrapper,
   networkmanager,
   rofi-unwrapped,
@@ -34,7 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
+  # Shebang of rofi-vpn
+  buildInputs = [ bashNonInteractive ];
 
   meta = {
     description = "Rofi-based interface to enable VPN connections with NetworkManager";
