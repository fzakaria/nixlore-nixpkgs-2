From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-msrv: avoid updating rc and beta releases
Date: Wed, 07 Jun 2023 20:08:41 +0000
Message-ID: <236513.patch.b33fe740d196@nixpkgs.nixlore.dev>
In-Reply-To: <236513@nixpkgs.nixlore.dev>
References: <236513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236513/commits/b33fe740d1960e651f7d43c2531f4db8d001859b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
(cherry picked from commit c54049db5cd08f410a162be0eddc6fbdb751f2dc)
---
 pkgs/development/tools/rust/cargo-msrv/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-msrv/default.nix b/pkgs/development/tools/rust/cargo-msrv/default.nix
index 55d57f1bfcb6..e8476474c03f 100644
--- a/pkgs/development/tools/rust/cargo-msrv/default.nix
+++ b/pkgs/development/tools/rust/cargo-msrv/default.nix
@@ -1,7 +1,6 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
-, nix-update-script
 , pkg-config
 , rustup
 , openssl
@@ -9,6 +8,7 @@
 , libiconv
 , Security
 , makeWrapper
+, gitUpdater
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -25,7 +25,10 @@ rustPlatform.buildRustPackage rec {
   cargoSha256 = "sha256-/Bspy94uIP/e4uJY8qo+UPK1tnPjglxiMWeYWx2qoHk=";
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+      ignoredVersions = ".(rc|beta).*";
+    };
   };
 
   # Integration tests fail
