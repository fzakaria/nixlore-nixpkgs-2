From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/37] gtklick: fix expression
Date: Tue, 03 Nov 2020 11:05:47 +0000
Message-ID: <102613.patch.9f50f97173cc@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/9f50f97173cc9ea29a6df5aebda861fb0f1192d2
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gtklick/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/gtklick/default.nix b/pkgs/applications/audio/gtklick/default.nix
index ff535e24b5dc..3aa7da8a3d9d 100644
--- a/pkgs/applications/audio/gtklick/default.nix
+++ b/pkgs/applications/audio/gtklick/default.nix
@@ -10,13 +10,16 @@ pythonPackages.buildPythonApplication rec {
   };
 
   requiredPythonModules = with pythonPackages; [
-    klick
     pyliblo
     pyGtkGlade
   ];
 
   nativeBuildInputs = [ gettext ];
 
+  makeWrapperArgs = [
+    "--prefix PATH ${stdenv.lib.makeBinPath [ klick ]}"
+  ];
+
   # wrapPythonPrograms breaks gtklick in the postFixup phase.
   # To fix it, apply wrapPythonPrograms and then clean up the wrapped file.
   postFixup = ''
