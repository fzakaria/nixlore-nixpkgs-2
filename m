From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rubyfmt: add support for macos arm64/x86
Date: Fri, 10 Feb 2023 08:26:30 +0000
Message-ID: <215651.patch.42fddd0710fa@nixpkgs.nixlore.dev>
In-Reply-To: <215651@nixpkgs.nixlore.dev>
References: <215651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215651/commits/42fddd0710fa1089f43ba5485aa3719dd095e515
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rubyfmt/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  5 ++++-
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rubyfmt/default.nix b/pkgs/development/tools/rubyfmt/default.nix
index 177444370ad8..6cf2324b1d41 100644
--- a/pkgs/development/tools/rubyfmt/default.nix
+++ b/pkgs/development/tools/rubyfmt/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , rustPlatform
 , fetchFromGitHub
 , autoconf
@@ -6,7 +7,13 @@
 , bison
 , ruby
 , zlib
+, readline
+, libiconv
+, libobjc
+, libunwind
 , libxcrypt
+, Foundation
+, Security
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,8 +38,22 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     zlib
     libxcrypt
+  ] ++ lib.optionals stdenv.isDarwin [
+    readline
+    libiconv
+    libobjc
+    libunwind
+    Foundation
+    Security
   ];
 
+  preConfigure = ''
+    pushd librubyfmt/ruby_checkout
+    autoreconf --install --force --verbose
+    ./configure
+    popd
+  '';
+
   cargoPatches = [
     # The 0.8.1 release did not have an up-to-date lock file. The rubyfmt
     # version in Cargo.toml was bumped, but it wasn't updated in the lock file.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2ec4254ad32..59f2eac57695 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17152,7 +17152,10 @@ with pkgs;
 
   rbenv = callPackage ../development/ruby-modules/rbenv { };
 
-  rubyfmt = callPackage ../development/tools/rubyfmt { };
+  rubyfmt = callPackage ../development/tools/rubyfmt {
+    inherit (darwin.apple_sdk.frameworks) Foundation Security;
+    inherit (darwin) libobjc;
+  };
 
   inherit (callPackage ../development/interpreters/ruby {
     inherit (darwin) libobjc libunwind;
