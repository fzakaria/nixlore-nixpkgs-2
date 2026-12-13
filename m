From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] av1an-unwrapped: enable version check
Date: Sun, 13 Dec 2026 18:40:38 +0000
Message-ID: <601965.patch.1ed0d68e302f@nixpkgs.nixlore.dev>
In-Reply-To: <601965@nixpkgs.nixlore.dev>
References: <601965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601965/commits/1ed0d68e302f90f336054a0082dbc547288b8857
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I93461eff333a5d7991d14f811922bb556a6a6964
---
 pkgs/by-name/av/av1an-unwrapped/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
index 985f9076ccab..a80f433276b1 100644
--- a/pkgs/by-name/av/av1an-unwrapped/package.nix
+++ b/pkgs/by-name/av/av1an-unwrapped/package.nix
@@ -39,10 +39,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     vapoursynth
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   nativeCheckInputs = [
     libaom.bin
     rav1e
-    versionCheckHook
   ];
 
   # The encode_tests integration suite drives the full encode pipeline
