From: "Alex Griffin" <a@ajgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] darkman: Add updateScript
Date: Mon, 11 Jul 2022 21:33:19 +0000
Message-ID: <181164.patch.e73d4cd59f09@nixpkgs.nixlore.dev>
In-Reply-To: <181164@nixpkgs.nixlore.dev>
References: <181164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181164/commits/e73d4cd59f094d8c536a6b8d986944d7ed3f4e91
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/darkman/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/darkman/default.nix b/pkgs/applications/misc/darkman/default.nix
index 7020899eb452..2ad33838bec5 100644
--- a/pkgs/applications/misc/darkman/default.nix
+++ b/pkgs/applications/misc/darkman/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitLab, buildGoModule, scdoc }:
+{ lib, fetchFromGitLab, buildGoModule, scdoc, nix-update-script }:
 
 buildGoModule rec {
   pname = "darkman";
@@ -35,6 +35,10 @@ buildGoModule rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    attrPath = pname;
+  };
+
   meta = with lib; {
     description =
       "Framework for dark-mode and light-mode transitions on Linux desktop";
