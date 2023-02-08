From: "Ariel Nunez" <54999+ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup
Date: Wed, 08 Feb 2023 23:57:11 +0000
Message-ID: <215404.patch.811e1cbaf364@nixpkgs.nixlore.dev>
In-Reply-To: <215404@nixpkgs.nixlore.dev>
References: <215404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215404/commits/811e1cbaf364e2a611edcc8c167f344d0b12d20e
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/blink/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/blink/default.nix b/pkgs/development/tools/blink/default.nix
index e071a2bfc9d5..2e338a3b8412 100644
--- a/pkgs/development/tools/blink/default.nix
+++ b/pkgs/development/tools/blink/default.nix
@@ -4,25 +4,24 @@
 
 stdenv.mkDerivation (rec {
   pname = "blink";
-  version = "7d3fa0d1525dd0863dd57cfc4a6e60000795fab6";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "jart";
     repo = "blink";
     rev = "${version}";
-    hash = "sha256-LbvMh3FyV8dHIIQhYAY8U1na79ksmrf5vFmWdfk5cC8=";
+    hash = "sha256-GQ1uOZr75CXLQ6aUX4oohJhwsYy41StaZiQRNrD/FXQ=";
   };
 
-  doCheck = false;
+  doCheck = true;
   enableParallelBuilding = true;
 
-  preCheck = ''
-    rm third_party/cosmo/cosmo.mk
-    # Removing that file because of the following problems:
-    #  > make: *** [third_party/cosmo/cosmo.mk:6: third_party/cosmo/2/intrin_test.com.dbg.gz] Error 127
-    #  > make: *** [third_party/cosmo/cosmo.mk:6: third_party/cosmo/2/lockscale_test.com.gz] Error 127
-    #  > make: *** [third_party/cosmo/cosmo.mk:6: third_party/cosmo/2/lockscale_test.com.dbg.gz] Error 127
-    #  > make: *** [third_party/cosmo/cosmo.mk:6: third_party/cosmo/2/palignr_test.com.gz] Error 127
+  checkPhase = ''
+          runHook preCheck
+          # The library author suggested this test as a fast one but very thorough.
+          # Right now they depend on downloading binaries and that is why it is commented out.
+          #make o//third_party/cosmo/2/intrin_test.com.ok
+          runHook postCheck
   '';
 
   installPhase = ''
