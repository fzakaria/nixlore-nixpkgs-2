From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-pack: Update LibreSSL to 3.5
Date: Sat, 08 Oct 2022 14:26:59 +0000
Message-ID: <195099.patch.8bed3364f02d@nixpkgs.nixlore.dev>
In-Reply-To: <195099@nixpkgs.nixlore.dev>
References: <195099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195099/commits/8bed3364f02d671fb76bc74227103b6921d8f5be
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreSSL 3.4 will soon become unsupported, and fortunately rust-openssl
now supports LibreSSL 3.5, so we can update this. We cannot yet update
it to 3.6, which is not yet supported by rust-openssl.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31e774dcad04..26a93a499afb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36882,7 +36882,7 @@ with pkgs;
 
   wasm-pack = callPackage ../development/tools/wasm-pack {
     inherit (darwin.apple_sdk.frameworks) Security;
-    libressl = libressl_3_4;
+    libressl = libressl_3_5;
   };
 
   wasynth = callPackage ../development/tools/wasynth { };
