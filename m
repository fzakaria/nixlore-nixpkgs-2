From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildRustPackage: add darwin Security to buildInputs
Date: Sun, 16 Aug 2020 04:44:29 +0000
Message-ID: <95556.patch.380ae8ba733b@nixpkgs.nixlore.dev>
In-Reply-To: <95556@nixpkgs.nixlore.dev>
References: <95556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95556/commits/380ae8ba733b5ffc0160398ff678a90479989e20
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index c292b8ea4d43..05182d493afc 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -8,6 +8,7 @@
 , rust
 , rustc
 , windows
+, darwin
 }:
 
 { name ? "${args.pname}-${args.version}"
@@ -89,7 +90,9 @@ stdenv.mkDerivation (args // {
   patchRegistryDeps = ./patch-registry-deps;
 
   nativeBuildInputs = nativeBuildInputs ++ [ cacert git cargo rustc ];
-  buildInputs = buildInputs ++ stdenv.lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
+  buildInputs = buildInputs
+  ++ stdenv.lib.optional stdenv.hostPlatform.isMinGW windows.pthreads
+  ++ stdenv.lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Security;
 
   patches = cargoPatches ++ patches;
 
