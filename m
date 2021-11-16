From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] sway: fix binfmt cross-compilation
Date: Tue, 16 Nov 2021 15:54:32 +0000
Message-ID: <146259.patch.5186e88eb343@nixpkgs.nixlore.dev>
In-Reply-To: <146259@nixpkgs.nixlore.dev>
References: <146259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146259/commits/5186e88eb34310fd066bc29683bbb50ee8b004a9
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index fb0cb31fad57..8267c0573ea5 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -35,8 +35,14 @@ stdenv.mkDerivation rec {
     echo -e '\ninclude /etc/sway/config.d/*' >> config.in
   '';
 
+  strictDeps = true;
+
+  # Pkg-config binary for machine MachineChoice.BUILD not found. Giving up.
+  # has to be in both depsBuildBuild and nativeBuildInputs
+  depsBuildBuild = [ pkg-config scdoc ];
+
   nativeBuildInputs = [
-    meson ninja pkg-config wayland-scanner scdoc
+    meson ninja pkg-config wayland-scanner
   ];
 
   buildInputs = [
