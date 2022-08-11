From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] electron: use wrapper instead of symlink for bin on darwin
Date: Thu, 11 Aug 2022 02:05:27 +0000
Message-ID: <186040.patch.bdd4d8f08aa3@nixpkgs.nixlore.dev>
In-Reply-To: <186040@nixpkgs.nixlore.dev>
References: <186040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186040/commits/bdd4d8f08aa38dfcec88267c417a204e37284d9a
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron fails to run through a symlink:

```
GPU process isn't usable. Goodbye.
```

(cherry picked from commit 4c476e1c70636614637a4c8fc0a1a90c4dee46f4)
---
 pkgs/development/tools/electron/generic.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/electron/generic.nix b/pkgs/development/tools/electron/generic.nix
index a4a234215a2e..7c3bcbe637d5 100644
--- a/pkgs/development/tools/electron/generic.nix
+++ b/pkgs/development/tools/electron/generic.nix
@@ -103,14 +103,17 @@ let
   };
 
   darwin = {
-    nativeBuildInputs = [ unzip ];
+    nativeBuildInputs = [
+      makeWrapper
+      unzip
+    ];
 
     buildCommand = ''
       mkdir -p $out/Applications
       unzip $src
       mv Electron.app $out/Applications
       mkdir -p $out/bin
-      ln -s $out/Applications/Electron.app/Contents/MacOS/Electron $out/bin/electron
+      makeWrapper $out/Applications/Electron.app/Contents/MacOS/Electron $out/bin/electron
     '';
   };
 in
