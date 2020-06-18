From: "Philipp Mildenberger" <philipp.mildenberger@koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: add checkPhase without --target which causes failing tests
Date: Thu, 18 Jun 2020 06:38:03 +0000
Message-ID: <90714.patch.54bba2ee123c@nixpkgs.nixlore.dev>
In-Reply-To: <90714@nixpkgs.nixlore.dev>
References: <90714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90714/commits/54bba2ee123c04b614fae06d7026959635bd2003
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index 5994e2829ed6..a52cc4621cb2 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -39,6 +39,13 @@ rustPlatform.buildRustPackage rec {
     export HOME=$TMPDIR
   '';
 
+  checkPhase = ''
+    runHook preCheck
+    echo "Running cargo test"
+    cargo test
+    runHook postCheck
+  '';
+
   meta = with lib; {
     description = "A modern shell written in Rust";
     homepage = "https://www.nushell.sh/";
