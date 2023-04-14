From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fix
Date: Fri, 14 Apr 2023 12:33:17 +0000
Message-ID: <226145.patch.619a58beb54e@nixpkgs.nixlore.dev>
In-Reply-To: <226145@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145/commits/619a58beb54eda81ac2d7b56935efee221326713
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 75dce98e3398..638f7f001b42 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -329,6 +329,16 @@ rec {
 
     # Other architectures should use ELF in embedded situations.
     elf          = {};
+    # Not really an ABI, rather an object format.
+    coff         = {
+      assertions = [
+        { assertion = platform: platform.isWindows || platform.isUefi;
+          message = ''
+            The "COFF" object file format is for Windows or UEFI targets.
+          '';
+        }
+      ];
+    };
 
     androideabi  = {};
     android      = {
@@ -377,12 +387,10 @@ rec {
     uclibceabihf = { float = "hard"; };
     uclibc       = {};
 
-    # object format, not an abi...
-    coff         = {}; # TODO: probably assert win32?
-
     unknown = {};
   };
 
+
   ################################################################################
 
   types.parsedPlatform = mkOptionType {
