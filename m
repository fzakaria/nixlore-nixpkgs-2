From: "Delan Azabani" <delan@azabani.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bore: optional for one, optionals for multiple
Date: Mon, 05 Jul 2021 03:28:15 +0000
Message-ID: <129295.patch.6b3be7f593d9@nixpkgs.nixlore.dev>
In-Reply-To: <129295@nixpkgs.nixlore.dev>
References: <129295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129295/commits/6b3be7f593d92540d669f4809df28508c363c321
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bore/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/bore/default.nix b/pkgs/tools/networking/bore/default.nix
index 365b66c5d9d0..b22cdb0c2ae4 100644
--- a/pkgs/tools/networking/bore/default.nix
+++ b/pkgs/tools/networking/bore/default.nix
@@ -17,11 +17,10 @@ rustPlatform.buildRustPackage rec {
   # FIXME can’t test --all-targets and --doc in a single invocation
   cargoTestFlags = "--features std --all-targets --workspace";
 
-  nativeBuildInputs = [ installShellFiles ] ++ lib.optional stdenv.isDarwin [
-    llvmPackages.libclang
-  ];
+  nativeBuildInputs = [ installShellFiles ]
+    ++ lib.optional stdenv.isDarwin llvmPackages.libclang;
 
-  buildInputs = lib.optional stdenv.isDarwin [
+  buildInputs = lib.optionals stdenv.isDarwin [
     Libsystem
     SystemConfiguration
   ];
