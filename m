From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] urbanterror: fix `configurePhase` phase
Date: Mon, 21 Aug 2023 20:01:39 +0000
Message-ID: <250604.patch.8f508af8dce8@nixpkgs.nixlore.dev>
In-Reply-To: <250604@nixpkgs.nixlore.dev>
References: <250604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250604/commits/8f508af8dce8fa5145ef6562449564a6b583da1c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `preConfigure` and external file instead.
---
 pkgs/games/urbanterror/Makefile.local |  5 +++++
 pkgs/games/urbanterror/default.nix    | 11 ++---------
 2 files changed, 7 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/games/urbanterror/Makefile.local

diff --git a/pkgs/games/urbanterror/Makefile.local b/pkgs/games/urbanterror/Makefile.local
new file mode 100644
index 0000000000000..aee08a8ade797
--- /dev/null
+++ b/pkgs/games/urbanterror/Makefile.local
@@ -0,0 +1,5 @@
+USE_CURL = 1
+USE_CURL_DLOPEN = 0
+USE_FREETYPE = 1
+USE_OPENAL = 1
+USE_OPENAL_DLOPEN = 0
diff --git a/pkgs/games/urbanterror/default.nix b/pkgs/games/urbanterror/default.nix
index 6c54984eccbf0..a1bf80784d03b 100644
--- a/pkgs/games/urbanterror/default.nix
+++ b/pkgs/games/urbanterror/default.nix
@@ -56,15 +56,8 @@ stdenv.mkDerivation {
     SDL
   ];
 
-  configurePhase = ''
-    runHook preConfigure
-
-    echo "USE_OPENAL = 1" > Makefile.local
-    echo "USE_OPENAL_DLOPEN = 0" >> Makefile.local
-    echo "USE_CURL = 1" >> Makefile.local
-    echo "USE_CURL_DLOPEN = 0" >> Makefile.local
-
-    runHook postConfigure
+  preConfigure = ''
+    cp ${./Makefile.local} ./Makefile.local
   '';
 
   installTargets = [ "copyfiles" ];
