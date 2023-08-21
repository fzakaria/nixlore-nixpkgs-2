From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zig.hook: reword
Date: Mon, 21 Aug 2023 11:48:07 +0000
Message-ID: <250532.patch.94af7c3597bd@nixpkgs.nixlore.dev>
In-Reply-To: <250532@nixpkgs.nixlore.dev>
References: <250532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250532/commits/94af7c3597bd0a3e30c2d14db1aea7eb86ec1762
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/hook.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
index 254a64597dd3..3d3e6f9ffee5 100644
--- a/pkgs/development/compilers/zig/hook.nix
+++ b/pkgs/development/compilers/zig/hook.nix
@@ -10,10 +10,13 @@ makeSetupHook {
 
   substitutions = {
     zig_default_flags =
-      if lib.versionAtLeast zig.version "0.11" then
-        "-Doptimize=ReleaseSafe -Dcpu=baseline"
-      else
-        "-Drelease-safe=true -Dcpu=baseline";
+      let
+        cpu = "-Dcpu=baseline";
+        releaseType = if lib.versionAtLeast zig.version "0.11"
+                      then "-Doptimize=ReleaseSafe"
+                      else "-Drelease-safe=true";
+      in
+        lib.concatStringsSep " " [ cpu releaseType ];
   };
 
   passthru = { inherit zig; };
