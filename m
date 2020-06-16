From: "Leon Schuermann" <leon@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] tpm2-abrmd: apply Nix style suggestion
Date: Tue, 16 Jun 2020 11:25:22 +0000
Message-ID: <90599.patch.aaf8b2bba8ab@nixpkgs.nixlore.dev>
In-Reply-To: <90599@nixpkgs.nixlore.dev>
References: <90599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90599/commits/aaf8b2bba8abb62ca3fb64f59342a0f0708b6fae
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tpm2-abrmd/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/tpm2-abrmd/default.nix b/pkgs/tools/security/tpm2-abrmd/default.nix
index d4a86e0ce665..67660ed031b2 100644
--- a/pkgs/tools/security/tpm2-abrmd/default.nix
+++ b/pkgs/tools/security/tpm2-abrmd/default.nix
@@ -34,10 +34,9 @@ stdenv.mkDerivation rec {
   # seems to require the path to the device TCTI (used for accessing
   # /dev/tpm0) in it's LD_LIBRARY_PATH
   postFixup = ''
-    wrapProgram $out/bin/tpm2-abrmd \
-      --suffix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [ tpm2-tss ]
-      }"
+    wrapProgram $out/bin/tpm2-abrmd --suffix LD_LIBRARY_PATH : "${
+      lib.makeLibraryPath [ tpm2-tss ]
+    }"
   '';
 
   meta = with lib; {
