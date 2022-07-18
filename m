From: "Wesley Merkel" <ooesili@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add curl as dependency to wasm-pack on all systems
Date: Mon, 18 Jul 2022 06:09:16 +0000
Message-ID: <181907.patch.1f2c092e7ec5@nixpkgs.nixlore.dev>
In-Reply-To: <181907@nixpkgs.nixlore.dev>
References: <181907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181907/commits/1f2c092e7ec564c60866838d5acc5c12f5a64a6d
X-GitHub-Login: ooesili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, wasm-pack currently issues a warning after many commands that
looks like this:

[WARN]: :-) [60] SSL peer certificate or SSH remote key was not OK (SSL certificate problem: unable to get local issuer certificate)

This error is caused by wasm-pack checking for updates in the background
whenever it runs. The `background_check_for_updates` procedure in
wasm-pack uses the curl crate which depends on libcurl, which doesn't
seem to work right on NixOS when the wasm-pack binary isn't linked
against libcurl. Adding curl as a build input removes this warning and
makes the update checking functionality work correctly.
---
 pkgs/development/tools/wasm-pack/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/wasm-pack/default.nix b/pkgs/development/tools/wasm-pack/default.nix
index 575d18f9e7dc..c444c7c41deb 100644
--- a/pkgs/development/tools/wasm-pack/default.nix
+++ b/pkgs/development/tools/wasm-pack/default.nix
@@ -23,11 +23,12 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
+    curl
     # LibreSSL works around segfault issues caused by OpenSSL being unable to
     # gracefully exit while doing work.
     # See: https://github.com/rustwasm/wasm-pack/issues/650
     libressl
-  ] ++ lib.optionals stdenv.isDarwin [ curl Security ];
+  ] ++ lib.optionals stdenv.isDarwin [ Security ];
 
   # Needed to get openssl-sys to use pkg-config.
   OPENSSL_NO_VENDOR = 1;
