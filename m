From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zola: aarch64-darwin support fixup
Date: Wed, 29 Sep 2021 20:17:32 +0000
Message-ID: <139958.patch.2becca7d444d@nixpkgs.nixlore.dev>
In-Reply-To: <139958@nixpkgs.nixlore.dev>
References: <139958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139958/commits/2becca7d444dcf365b66f647d4fed440ead8a883
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- buildInputs: include libsass unconditionally
- lib.{optional -> optionals}
---
 pkgs/applications/misc/zola/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zola/default.nix b/pkgs/applications/misc/zola/default.nix
index ab6bcc74726c..6c24f65d7624 100644
--- a/pkgs/applications/misc/zola/default.nix
+++ b/pkgs/applications/misc/zola/default.nix
@@ -32,9 +32,9 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     openssl
     oniguruma
-  ] ++ lib.optional stdenv.isDarwin [
-    CoreServices
     libsass
+  ] ++ lib.optionals stdenv.isDarwin [
+    CoreServices
   ];
 
   RUSTONIG_SYSTEM_LIBONIG = true;
