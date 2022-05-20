From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coreboot-toolchain: if gnat11.meta.broken then omit ada
Date: Fri, 20 May 2022 22:01:01 +0000
Message-ID: <173808.patch.7a7b78f662dc@nixpkgs.nixlore.dev>
In-Reply-To: <173808@nixpkgs.nixlore.dev>
References: <173808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173808/commits/7a7b78f662dceb5fede9e67c1658a6c908f960a5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnat requires a long and increasingly-fragile bootstrapping chain; it
broke days before ZHF 22.05, which risked causing coreboot-tools to be
marked broken.  To guard against this in the future, we fall back to
omitting ada support (and therefore libgfxinit) rather than failing
completely.

Tested with gnat11 marked broken.

On my system, PR #171223 is also required in order to fully unbreak
coreboot-toolchain.  YMMV.
---
 .../tools/misc/coreboot-toolchain/default.nix        | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index c49fb15610e3..4c67515d6b18 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -9,6 +9,7 @@ let
     , getopt
     , git
     , gnat11
+    , gcc11
     , lib
     , perl
     , stdenvNoCC
@@ -33,7 +34,16 @@ let
       };
 
       nativeBuildInputs = [ bison curl git perl ];
-      buildInputs = [ flex gnat11 zlib ];
+      buildInputs = [
+        flex zlib
+
+        # gnat requires a long and increasingly-fragile bootstrapping
+        # chain; it broke days before ZHF 22.05, which risked causing
+        # coreboot-tools to be marked broken.  To guard against this
+        # in the future, we fall back to omitting ada support (and
+        # therefore libgfxinit) rather than failing completely.
+        (if gnat11.meta.broken then gcc11 else gnat11)
+      ];
 
       enableParallelBuilding = true;
       dontConfigure = true;
