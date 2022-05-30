From: "Robert Scott" <robert.scott@digital.cabinet-office.gov.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uamqp: use openssl on darwin-aarch64
Date: Mon, 30 May 2022 21:59:30 +0000
Message-ID: <175533.patch.b6927692f1ce@nixpkgs.nixlore.dev>
In-Reply-To: <175533@nixpkgs.nixlore.dev>
References: <175533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175533/commits/b6927692f1ce9ca0002627d330e973957e70cbdc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

azure's libraries aren't happy enough with our macos sdk on aarch64
to let us use applessl

(cherry picked from commit 6f7557f8c6f2727a0398786c1100a9c232bf2f5d)
---
 pkgs/development/python-modules/uamqp/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/uamqp/default.nix b/pkgs/development/python-modules/uamqp/default.nix
index 61979da58d4c..261e50b9afab 100644
--- a/pkgs/development/python-modules/uamqp/default.nix
+++ b/pkgs/development/python-modules/uamqp/default.nix
@@ -27,6 +27,19 @@ buildPythonPackage rec {
     ./darwin-azure-c-shared-utility-corefoundation.patch
   ];
 
+  postPatch = lib.optionalString (stdenv.isDarwin && !stdenv.isx86_64) ''
+    # force darwin aarch64 to use openssl instead of applessl, removing
+    # some quirks upstream thinks they need to use openssl on macos
+    sed -i \
+      -e '/^use_openssl =/cuse_openssl = True' \
+      -e 's/\bazssl\b/ssl/' \
+      -e 's/\bazcrypto\b/crypto/' \
+      setup.py
+    sed -i \
+      -e '/#define EVP_PKEY_id/d' \
+      src/vendor/azure-uamqp-c/deps/azure-c-shared-utility/adapters/x509_openssl.c
+  '';
+
   nativeBuildInputs = [
     cmake
   ];
