From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rust-analyzer: disable install check due to #93119
Date: Tue, 23 Jun 2020 14:37:10 +0000
Message-ID: <91359.patch.26de7b3711f8@nixpkgs.nixlore.dev>
In-Reply-To: <91359@nixpkgs.nixlore.dev>
References: <91359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91359/commits/26de7b3711f8818a1c8d973ad81be5106e9c39da
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rust-analyzer/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/rust-analyzer/generic.nix b/pkgs/development/tools/rust/rust-analyzer/generic.nix
index d1dab3423bc5..d5ac9eaa5ee4 100644
--- a/pkgs/development/tools/rust/rust-analyzer/generic.nix
+++ b/pkgs/development/tools/rust/rust-analyzer/generic.nix
@@ -35,7 +35,8 @@ rustPlatform.buildRustPackage {
     export RUST_SRC_PATH=${rustPlatform.rustcSrc}
   '';
 
-  doInstallCheck = true;
+  # Temporary disabled until #93119 is fixed.
+  doInstallCheck = false;
   installCheckPhase = ''
     runHook preInstallCheck
     versionOutput="$($out/bin/rust-analyzer --version)"
