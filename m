From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] be more explicit about the file being internal
Date: Sun, 02 Jan 2022 11:06:42 +0000
Message-ID: <153194.patch.8866381d3480@nixpkgs.nixlore.dev>
In-Reply-To: <153194@nixpkgs.nixlore.dev>
References: <153194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153194/commits/8866381d3480194f37a3eda5264f4b9fd67d9d0d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/mkshell/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
index 78ec721965fe..c9de7f24b24c 100644
--- a/pkgs/build-support/mkshell/default.nix
+++ b/pkgs/build-support/mkshell/default.nix
@@ -44,9 +44,10 @@ stdenv.mkDerivation ({
   phases = [ "buildPhase" ];
 
   buildPhase = ''
-    echo "-------------------------------------------" >> $out
-    echo " Do not use this file. See the mkShell doc." >>$out
-    echo "-------------------------------------------" >> $out
+    echo "------------------------------------------------------------" >>$out
+    echo " WARNING: this file existence or location is not guaranteed." >>$out
+    echo " It is an internal implementation detail for pkgs.mkShell."   >>$out
+    echo "------------------------------------------------------------" >>$out
     echo >> $out
     # Record all build inputs as runtime dependencies
     export >> $out
