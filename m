From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/37] gtklick: fix expression
Date: Tue, 03 Nov 2020 11:05:46 +0000
Message-ID: <102613.patch.53803de8d065@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/53803de8d06524917857d2f0189bf6ee908fccb2
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gtklick/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/gtklick/default.nix b/pkgs/applications/audio/gtklick/default.nix
index 25c099ef5101..ff535e24b5dc 100644
--- a/pkgs/applications/audio/gtklick/default.nix
+++ b/pkgs/applications/audio/gtklick/default.nix
@@ -10,14 +10,13 @@ pythonPackages.buildPythonApplication rec {
   };
 
   requiredPythonModules = with pythonPackages; [
+    klick
     pyliblo
     pyGtkGlade
   ];
 
   nativeBuildInputs = [ gettext ];
 
-  requiredPythonModules = [ klick ];
-
   # wrapPythonPrograms breaks gtklick in the postFixup phase.
   # To fix it, apply wrapPythonPrograms and then clean up the wrapped file.
   postFixup = ''
