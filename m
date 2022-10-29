From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] cargo-c: fix cross and static
Date: Sat, 29 Oct 2022 06:58:22 +0000
Message-ID: <198410.patch.5c450c54299f@nixpkgs.nixlore.dev>
In-Reply-To: <198410@nixpkgs.nixlore.dev>
References: <198410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198410/commits/5c450c54299f3f3d1197664c1c122cadefbf3616
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-c/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-c/default.nix b/pkgs/development/tools/rust/cargo-c/default.nix
index e478f909a243..c9a75b28dcc1 100644
--- a/pkgs/development/tools/rust/cargo-c/default.nix
+++ b/pkgs/development/tools/rust/cargo-c/default.nix
@@ -2,7 +2,9 @@
 , rustPlatform
 , fetchCrate
 , pkg-config
+, zlib
 , curl
+, libssh2
 , openssl
 , stdenv
 , CoreFoundation
@@ -23,12 +25,16 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-JrlEWgKbTqQG/JYFqBR53eB58fa29c/+vIdSNGoS5Y0=";
 
-  nativeBuildInputs = [ pkg-config (lib.getDev curl) ];
-  buildInputs = [ openssl curl ] ++ lib.optionals stdenv.isDarwin [
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [ pkg-config (lib.getDev curl) (lib.getDev libssh2) zlib ];
+  buildInputs = [ openssl curl libssh2 stdenv.cc.cc.lib ] ++ lib.optionals stdenv.isDarwin [
     CoreFoundation
     libiconv
     Security
   ];
+  NIX_LDFLAGS = "-lc -lm -lgcc ";
+  LIBSSH2_SYS_USE_PKG_CONFIG = "1";
 
   # Ensure that we are avoiding build of the curl vendored in curl-sys
   doInstallCheck = stdenv.hostPlatform.libc == "glibc";
