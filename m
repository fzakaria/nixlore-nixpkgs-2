From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nux: refactor
Date: Fri, 07 Apr 2023 02:08:37 +0000
Message-ID: <225087.patch.f7ef024b3f18@nixpkgs.nixlore.dev>
In-Reply-To: <225087@nixpkgs.nixlore.dev>
References: <225087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225087/commits/f7ef024b3f1887e796cd4aa1e6d56a4b37e28aa0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nux/default.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/nux/default.nix b/pkgs/tools/misc/nux/default.nix
index d3f26d850e5f..a852f830937b 100644
--- a/pkgs/tools/misc/nux/default.nix
+++ b/pkgs/tools/misc/nux/default.nix
@@ -5,31 +5,34 @@
 , installShellFiles
 }:
 
-rustPlatform.buildRustPackage rec {
+let
   pname = "nux";
   version = "0.1.4";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "NuxPackage";
     repo = pname;
     rev = version;
-    sha256 = "sha256-k3HRaWN8/MTZRGWBxI8RRK0tcSYBbSLs3vHkUdLGTc8";
+    hash = "sha256-k3HRaWN8/MTZRGWBxI8RRK0tcSYBbSLs3vHkUdLGTc8";
   };
 
-  cargoSha256 = "sha256-wfUr3dcdALMEgJ6CaXhK4Gqk6xflCnov9tELA63drV4=";
+  cargoHash = "sha256-wfUr3dcdALMEgJ6CaXhK4Gqk6xflCnov9tELA63drV4=";
 
-  preFixup = ''
+  nativeBuildInputs = [ asciidoctor installShellFiles ];
+
+  postInstall = ''
     installManPage $releaseDir/build/nux-*/out/nux.1
     installShellCompletion $releaseDir/build/nux-*/out/nux.{bash,fish}
     installShellCompletion $releaseDir/build/nux-*/out/_nux
-
   '';
-  nativeBuildInputs = [ asciidoctor installShellFiles ];
 
-  meta = with lib; {
-    description = "A wrapper over the nix cli";
+  meta = {
     homepage = "https://github.com/NuxPackage/nux";
-    license = with licenses; [ gpl3 ];
-    maintainers = with maintainers; [ drzoidberg ];
+    description = "A wrapper over the nix cli";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
