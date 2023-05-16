From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swayrbar: Fix pulseaudio as optional dependency (default: disabled)
Date: Tue, 16 May 2023 08:53:57 +0000
Message-ID: <232186.patch.5610d2ec67a4@nixpkgs.nixlore.dev>
In-Reply-To: <232186@nixpkgs.nixlore.dev>
References: <232186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232186/commits/5610d2ec67a4b54bfdf722cb3a2afd8342ee56fe
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/swayrbar/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/wayland/swayrbar/default.nix b/pkgs/tools/wayland/swayrbar/default.nix
index 72f2d8b93be3..79cc1635a9cd 100644
--- a/pkgs/tools/wayland/swayrbar/default.nix
+++ b/pkgs/tools/wayland/swayrbar/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromSourcehut, rustPlatform }:
+{ lib, fetchFromSourcehut, rustPlatform, makeWrapper, withPulseaudio ? false, pulseaudio }:
 
 rustPlatform.buildRustPackage rec {
   pname = "swayrbar";
@@ -16,10 +16,17 @@ rustPlatform.buildRustPackage rec {
   # don't build swayr
   buildAndTestSubdir = pname;
 
+  nativeBuildInputs = [ makeWrapper ];
+
   preCheck = ''
     export HOME=$TMPDIR
   '';
 
+  postInstall = lib.optionals withPulseaudio ''
+    wrapProgram "$out/bin/swayrbar" \
+      --prefix PATH : "$out/bin:${lib.makeBinPath [ pulseaudio ]}"
+  '';
+
   meta = with lib; {
     description = "Status command for sway's swaybar implementing the swaybar-protocol";
     homepage = "https://git.sr.ht/~tsdh/swayr#a-idswayrbarswayrbara";
