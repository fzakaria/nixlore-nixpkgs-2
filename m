From: "Julian Hofer" <julianhofer@gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: use --features=dataframe by default
Date: Mon, 27 Feb 2023 18:37:52 +0000
Message-ID: <218663.patch.1e739836129a@nixpkgs.nixlore.dev>
In-Reply-To: <218663@nixpkgs.nixlore.dev>
References: <218663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218663/commits/1e739836129acf5dc87f948bbeede2f897922630
X-GitHub-Login: Hofer-Julian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The feature "extra" doesn't do anything anymore:
https://github.com/nushell/nushell/blob/ba5258d7165423b360edf1747d0ffec00052db13/Cargo.toml#L111
---
 pkgs/shells/nushell/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index a5f9ae2f94e5..62cb9b26a782 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -16,7 +16,7 @@
 , Security
 , nghttp2
 , libgit2
-, withExtraFeatures ? true
+, withDataFrame ? true
 , testers
 , nushell
 , nix-update-script
@@ -39,15 +39,15 @@ rustPlatform.buildRustPackage rec {
   cargoPatches = [ ./zstd-pkg-config.patch ];
 
   nativeBuildInputs = [ pkg-config ]
-    ++ lib.optionals (withExtraFeatures && stdenv.isLinux) [ python3 ]
+    ++ lib.optionals (withDataFrame && stdenv.isLinux) [ python3 ]
     ++ lib.optionals stdenv.isDarwin [ rustPlatform.bindgenHook ];
 
   buildInputs = [ openssl zstd ]
     ++ lib.optionals stdenv.isDarwin [ zlib libiconv Libsystem Security ]
-    ++ lib.optionals (withExtraFeatures && stdenv.isLinux) [ xorg.libX11 ]
-    ++ lib.optionals (withExtraFeatures && stdenv.isDarwin) [ AppKit nghttp2 libgit2 ];
+    ++ lib.optionals (withDataFrame && stdenv.isLinux) [ xorg.libX11 ]
+    ++ lib.optionals (withDataFrame && stdenv.isDarwin) [ AppKit nghttp2 libgit2 ];
 
-  buildFeatures = lib.optional withExtraFeatures "extra";
+  buildFeatures = lib.optional withDataFrame "dataframe";
 
   # TODO investigate why tests are broken on darwin
   # failures show that tests try to write to paths
