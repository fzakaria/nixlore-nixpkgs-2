From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pueue: pick up fixes to several tests
Date: Tue, 09 Aug 2022 04:05:59 +0000
Message-ID: <185747.patch.aeac02003ddb@nixpkgs.nixlore.dev>
In-Reply-To: <185747@nixpkgs.nixlore.dev>
References: <185747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185747/commits/aeac02003ddb9df2661f23ac50b89f5b1bdb4521
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pueue/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/pueue/default.nix b/pkgs/applications/misc/pueue/default.nix
index 27f4afb435f8..9d2a58bea158 100644
--- a/pkgs/applications/misc/pueue/default.nix
+++ b/pkgs/applications/misc/pueue/default.nix
@@ -14,11 +14,11 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "Nukesor";
     repo = "pueue";
-    rev = "v${version}";
-    hash = "sha256-xUTkjj/PdlgDEp2VMwBuRtF/9iGGiN4FZizdOdcbTag=";
+    rev = "b0686da99806357aa7d207586f6d937fcc0d7fea";
+    hash = "sha256-PlTDFXkRlScv1bfNJfz85PJh/yU6kChR4yVAJkPd1oo=";
   };
 
-  cargoSha256 = "sha256-7VdPu+9RYoj4Xfb3J6GLOji7Fqxkk+Fswi4C4q33+jk=";
+  cargoSha256 = "sha256-I2XDifbSolS6riPJVJLuyqehcBus1T4JnRsRCvIEmjc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -28,7 +28,6 @@ rustPlatform.buildRustPackage rec {
   ];
 
   checkFlags = [
-    "--test client_tests"
     "--skip=test_single_huge_payload"
     "--skip=test_create_unix_socket"
   ];
