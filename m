From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wip frida, header mostly no longer jacked, besides glib reexports
Date: Fri, 08 Sep 2023 14:24:19 +0000
Message-ID: <254047.patch.c375d6e021ac@nixpkgs.nixlore.dev>
In-Reply-To: <254047@nixpkgs.nixlore.dev>
References: <254047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254047/commits/c375d6e021ac8658b985e225b2bb0a53b5fcc8db
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/frida/lib-wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/frida/lib-wrapper.nix b/pkgs/development/libraries/frida/lib-wrapper.nix
index 92c16cf28d2d..f634ff58f78d 100644
--- a/pkgs/development/libraries/frida/lib-wrapper.nix
+++ b/pkgs/development/libraries/frida/lib-wrapper.nix
@@ -3,6 +3,7 @@
 # build.
 { platforms
 , srcs
+, capstone
 , lib
 , stdenv
 , python3
@@ -117,7 +118,7 @@ stdenv.mkDerivation {
 
   # Include all includes within the unwrapped distribution and the build inputs
   # of the unwrapped distribution (chiefly glib).
-  env.FRIDA_LIB_ROOTS = builtins.concatStringsSep " " [ unwrapped glib.out glib.dev ];
+  env.FRIDA_LIB_ROOTS = builtins.concatStringsSep " " [ unwrapped glib.out glib.dev capstone ];
 
   meta = unwrapped.meta;
 }
