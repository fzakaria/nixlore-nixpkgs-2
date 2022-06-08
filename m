From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.onlykey-solo-python: make compatible with fido2 1.0.0
Date: Wed, 08 Jun 2022 19:57:25 +0000
Message-ID: <176949.patch.8afb00241c19@nixpkgs.nixlore.dev>
In-Reply-To: <176949@nixpkgs.nixlore.dev>
References: <176949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176949/commits/8afb00241c19b16a1882a1b58945055ffe70c109
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onlykey-solo-python/default.nix       | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/onlykey-solo-python/default.nix b/pkgs/development/python-modules/onlykey-solo-python/default.nix
index 91f36b01dd4d..d8030a892a56 100644
--- a/pkgs/development/python-modules/onlykey-solo-python/default.nix
+++ b/pkgs/development/python-modules/onlykey-solo-python/default.nix
@@ -1,6 +1,7 @@
 { buildPythonPackage
 , click
 , ecdsa
+, fetchpatch
 , fetchPypi
 , fido2
 , intelhex
@@ -19,6 +20,14 @@ buildPythonPackage rec {
     sha256 = "sha256-Mbi5So2OgeXjg4Fzg7v2gAJuh1Y7ZCYu8Lrha/7PQfY=";
   };
 
+  patches = [
+    # https://github.com/trustcrypto/onlykey-solo-python/pull/2
+    (fetchpatch {
+      url = "https://github.com/trustcrypto/onlykey-solo-python/commit/c5a86506f940d4e8fbb670ed665ddca48779cbe9.patch";
+      hash = "sha256-LhCUR5QH9Je/Nr185HgQxfkCtat8W2Huv62zr5Mlrn4=";
+    })
+  ];
+
   propagatedBuildInputs = [ click ecdsa fido2 intelhex pyserial pyusb requests ];
 
   # no tests
