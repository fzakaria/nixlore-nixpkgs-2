From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsi686Linux: Define as `self` if we are already x86_32 linux
Date: Fri, 14 Oct 2022 14:03:42 +0000
Message-ID: <195983.patch.4240f0c408e4@nixpkgs.nixlore.dev>
In-Reply-To: <195983@nixpkgs.nixlore.dev>
References: <195983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195983/commits/4240f0c408e40deaad6e4248fdf853fbfd18b96f
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index e78197bd0363..44b6a65d6cdc 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -220,17 +220,22 @@ let
 
     # All packages built for i686 Linux.
     # Used by wine, firefox with debugging version of Flash, ...
-    pkgsi686Linux = if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then nixpkgsFun {
-      overlays = [ (self': super': {
-        pkgsi686Linux = super';
-      })] ++ overlays;
-      ${if stdenv.hostPlatform == stdenv.buildPlatform
-        then "localSystem" else "crossSystem"} = {
-        parsed = stdenv.hostPlatform.parsed // {
-          cpu = lib.systems.parse.cpuTypes.i686;
-        };
-      };
-    } else throw "i686 Linux package set can only be used with the x86 family.";
+    pkgsi686Linux =
+      if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_32
+        then self
+      else if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86
+        then nixpkgsFun {
+          overlays = [ (self': super': {
+            pkgsi686Linux = super';
+          })] ++ overlays;
+          ${if stdenv.hostPlatform == stdenv.buildPlatform
+            then "localSystem" else "crossSystem"} = {
+            parsed = stdenv.hostPlatform.parsed // {
+              cpu = lib.systems.parse.cpuTypes.i686;
+            };
+          };
+        }
+      else throw "i686 Linux package set can only be used with the x86 family.";
 
     # Extend the package set with zero or more overlays. This preserves
     # preexisting overlays. Prefer to initialize with the right overlays
