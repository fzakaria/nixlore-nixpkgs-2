From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffutils: Fix build on Rosetta and musl arm64
Date: Mon, 03 Jul 2023 13:23:00 +0000
Message-ID: <241281.patch.4a7d3a4cec3b@nixpkgs.nixlore.dev>
In-Reply-To: <241281@nixpkgs.nixlore.dev>
References: <241281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241281/commits/4a7d3a4cec3be2aedae17a9a7caf3952caf97cc9
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/diffutils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/text/diffutils/default.nix b/pkgs/tools/text/diffutils/default.nix
index 7b2660a71149..b787c2ff47a5 100644
--- a/pkgs/tools/text/diffutils/default.nix
+++ b/pkgs/tools/text/diffutils/default.nix
@@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-kOXpPMck5OvhLt6A3xY0Bjx6hVaSaFkZv+YLVWyb0J4=";
   };
 
+  # Appears to fail on Rosetta and Musl on aarch64: https://github.com/NixOS/nixpkgs/pull/233306
+  postPatch = if stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isAarch64) then ''
+    sed -i 's:gnulib-tests::g' Makefile.in
+  '' else null;
+
   outputs = [ "out" "info" ];
 
   nativeBuildInputs = [ (lib.getBin xz) ];
