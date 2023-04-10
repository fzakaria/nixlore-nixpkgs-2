From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: add dataframes by default
Date: Mon, 10 Apr 2023 13:52:40 +0000
Message-ID: <225575.patch.68a0585d39c1@nixpkgs.nixlore.dev>
In-Reply-To: <225575@nixpkgs.nixlore.dev>
References: <225575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225575/commits/68a0585d39c14b9fe9bb54bcf23e3bae02055f14
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index c2196952e8b7..631124958ad3 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -16,6 +16,7 @@
 , libgit2
 , doCheck ? true
 , withDefaultFeatures ? true
+, withDataframes ? true
 , additionalFeatures ? (p: p)
 , testers
 , nushell
@@ -47,7 +48,10 @@ rustPlatform.buildRustPackage (
     ++ lib.optionals (withDefaultFeatures && stdenv.isLinux) [ xorg.libX11 ]
     ++ lib.optionals (withDefaultFeatures && stdenv.isDarwin) [ AppKit nghttp2 libgit2 ];
 
-  buildFeatures = additionalFeatures [ (lib.optional withDefaultFeatures "default") ];
+  buildFeatures = additionalFeatures [
+    (lib.optional withDefaultFeatures "default")
+    (lib.optional withDataframes "dataframe")
+  ];
 
   # TODO investigate why tests are broken on darwin
   # failures show that tests try to write to paths
