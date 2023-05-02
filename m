From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: use hydraPlatforms instead of doCheck
Date: Tue, 02 May 2023 22:01:00 +0000
Message-ID: <229552.patch.4ebf6e9961a8@nixpkgs.nixlore.dev>
In-Reply-To: <229552@nixpkgs.nixlore.dev>
References: <229552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229552/commits/4ebf6e9961a8ecbc6586112b3aa28c68a69f2848
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the restriction to run tests are related to the Hydra
infrastrucutre and limitations on the virtualized environment, use
hydraPlatforms instead of doCheck to skip tests only on Hydra.
---
 pkgs/development/interpreters/wasmtime/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
index 4103741dacef..542c01db25fa 100644
--- a/pkgs/development/interpreters/wasmtime/default.nix
+++ b/pkgs/development/interpreters/wasmtime/default.nix
@@ -21,13 +21,13 @@ rustPlatform.buildRustPackage rec {
 
   outputs = [ "out" "dev" ];
 
-  # We disable tests on x86_64-darwin because Hydra runners do not
-  # support SSE3, SSSE3, SSE4.1 and SSE4.2 at this time. This is
-  # required by wasmtime. Given this is very specific to Hydra
-  # runners, just disable tests on this platform, so we don't get
-  # false positives of this package being broken due to failed runs on
-  # Hydra (e.g. https://hydra.nixos.org/build/187667794/)
-  doCheck = (stdenv.system != "x86_64-darwin");
+  # We only enable x86_64-linux Hydra platform because not all
+  # virtualized Hydra runners support SSE3, SSSE3, SSE4.1 and SSE4.2
+  # at this time. This is required by wasmtime. Given this is very
+  # specific to Hydra runners, only enable tests for this platform, so
+  # we don't get false positives
+  # (e.g. https://hydra.nixos.org/build/187667794/)
+  hydraPlatforms = [ "x86_64-linux" ];
   cargoTestFlags = [
     "--package wasmtime-runtime"
   ];
