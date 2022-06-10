From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sketchybar: add -fcommon workaround
Date: Fri, 10 Jun 2022 07:51:39 +0000
Message-ID: <177143.patch.216b7528bd3e@nixpkgs.nixlore.dev>
In-Reply-To: <177143@nixpkgs.nixlore.dev>
References: <177143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177143/commits/216b7528bd3ef7de85cbaedb84e2ce554eaf13ea
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround build failure on -fno-common toolchains like upstream
gcc-10 or llvm-11. Otherwise build fails as:

    duplicate symbol '_g_mach_server' in: sketchybar-f11c76.o workspace.om
---
 pkgs/os-specific/darwin/sketchybar/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/darwin/sketchybar/default.nix b/pkgs/os-specific/darwin/sketchybar/default.nix
index d85bdf0b65ca..49b64d086e70 100644
--- a/pkgs/os-specific/darwin/sketchybar/default.nix
+++ b/pkgs/os-specific/darwin/sketchybar/default.nix
@@ -19,6 +19,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-xkgNPVrGxmi8377+G1HQ8SdwS0fOnGhwYy43yLRyvF0=";
   };
 
+  # Workaround build failure on -fno-common toolchains:
+  #   duplicate symbol '_g_mach_server' in: sketchybar-f11c76.o workspace.om
+  # TODO: drop when upstream gets a fix for it:
+  #   https://github.com/FelixKratz/SketchyBar/issues/192
+  NIX_CFLAGS_COMPILE = "-fcommon";
+
   buildInputs = [ Carbon Cocoa SkyLight ]
     ++ lib.optionals (stdenv.system == "x86_64-darwin") [ memstreamHook ];
 
