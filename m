From: "Neil Mayhew" <nix@neil.mayhew.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/35] haskellPackages.debian: Fix test failures for ghc 9
Date: Sat, 14 May 2022 05:58:25 +0000
Message-ID: <172982.patch.58bb9995a8a9@nixpkgs.nixlore.dev>
In-Reply-To: <172982@nixpkgs.nixlore.dev>
References: <172982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172982/commits/58bb9995a8a9f192d9e94ce842d728e8ab1d8332
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 109ab8b9fe8f..9a4d5ac6322a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2645,4 +2645,11 @@ self: super: {
   servant-cassava = assert super.servant-cassava.version == "0.10.1";
     doJailbreak super.servant-cassava;
 
+  # Fix tests failure for ghc 9 (https://github.com/clinty/debian-haskell/pull/3)
+  debian = appendPatch (fetchpatch {
+    name = "debian-haskell.3.patch";
+    url = "https://github.com/clinty/debian-haskell/pull/3/commits/47441c8e4a7a00a3c8825eec98bf7a823594f9be.patch";
+    sha256 = "0wxpqazjnal9naibapg63nm7x6qz0lklcfw2m5mzjrh2q9x2cvnd";
+  }) super.debian;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
