From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urllib3: remove pyopenssl dependency on aarch64-darwin
Date: Thu, 07 Jul 2022 10:18:26 +0000
Message-ID: <180484.patch.2c32909fc4d1@nixpkgs.nixlore.dev>
In-Reply-To: <180484@nixpkgs.nixlore.dev>
References: <180484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180484/commits/2c32909fc4d1ca4123b8344050ab45a4f7508a04
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urllib3/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
index 8a79241eebca..2bd72c177724 100644
--- a/pkgs/development/python-modules/urllib3/default.nix
+++ b/pkgs/development/python-modules/urllib3/default.nix
@@ -14,6 +14,7 @@
 , pytest-freezegun
 , pytest-timeout
 , pytestCheckHook
+, stdenv
 , tornado
 , trustme
 }:
@@ -65,7 +66,11 @@ buildPythonPackage rec {
 
   passthru.optional-dependencies = {
     brotli = if isPyPy then [ brotlicffi ] else [ brotli ];
-    secure = [ certifi cryptography idna pyopenssl ];
+    # pyopenssl is broken on aarch64-darwin
+    # and it is hardly used by dependent packages
+    # https://github.com/NixOS/nixpkgs/pull/172397
+    secure = [ certifi cryptography idna ] ++
+      lib.optional (!(stdenv.isDarwin && stdenv.isAarch64)) [ pyopenssl ];
     socks = [ pysocks ];
   };
 
