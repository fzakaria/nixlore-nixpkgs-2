From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zig.hook: clean up
Date: Tue, 22 Aug 2023 02:37:12 +0000
Message-ID: <250653.patch.e98137a0a058@nixpkgs.nixlore.dev>
In-Reply-To: <250653@nixpkgs.nixlore.dev>
References: <250653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250653/commits/e98137a0a058cc16db63009a74004bba9ff658b6
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove noop `lib.concatStringsSep`
- reformat `releaseType`
- inline `cpu`
---
 pkgs/development/compilers/zig/hook.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
index 3d3e6f9ffee5a..788c432591ee7 100644
--- a/pkgs/development/compilers/zig/hook.nix
+++ b/pkgs/development/compilers/zig/hook.nix
@@ -11,12 +11,13 @@ makeSetupHook {
   substitutions = {
     zig_default_flags =
       let
-        cpu = "-Dcpu=baseline";
-        releaseType = if lib.versionAtLeast zig.version "0.11"
-                      then "-Doptimize=ReleaseSafe"
-                      else "-Drelease-safe=true";
+        releaseType =
+          if lib.versionAtLeast zig.version "0.11" then
+            "-Doptimize=ReleaseSafe"
+          else
+            "-Drelease-safe=true";
       in
-        lib.concatStringsSep " " [ cpu releaseType ];
+      [ "-Dcpu=baseline" releaseType ];
   };
 
   passthru = { inherit zig; };
