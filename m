From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] python2Packages.bip_utils: disable python2
Date: Sat, 15 Aug 2020 23:02:23 +0000
Message-ID: <95540.patch.164d61f1b79b@nixpkgs.nixlore.dev>
In-Reply-To: <95540@nixpkgs.nixlore.dev>
References: <95540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95540/commits/164d61f1b79be5bcb6ccb5cdeb8eaed23187f844
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  Processing ./bip_utils-1.0.5-py2-none-any.whl
  ERROR: Package 'bip-utils' requires a different Python: 2.7.18 not in '>=3.6'
```
---
 pkgs/development/python-modules/bip_utils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bip_utils/default.nix b/pkgs/development/python-modules/bip_utils/default.nix
index c178550eb044..ff4fae389cdf 100644
--- a/pkgs/development/python-modules/bip_utils/default.nix
+++ b/pkgs/development/python-modules/bip_utils/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 , ecdsa
 , pysha3
 }:
@@ -8,6 +9,7 @@
 buildPythonPackage rec {
   pname = "bip_utils";
   version = "1.0.5";
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
