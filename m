From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/91] python3Packages.validators: disable <python3.5
Date: Sat, 29 Aug 2020 12:50:31 +0000
Message-ID: <96603.patch.1df01342cfec@nixpkgs.nixlore.dev>
In-Reply-To: <96603@nixpkgs.nixlore.dev>
References: <96603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96603/commits/1df01342cfec804137626671aab62ecc7744568c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  Processing ./validators-0.17.1-py2-none-any.whl
  ERROR: Package 'validators' requires a different Python: 2.7.18 not in '>=3.4'
```
---
 pkgs/development/python-modules/validators/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/validators/default.nix b/pkgs/development/python-modules/validators/default.nix
index c6297fd13fe3..6ec8db340681 100644
--- a/pkgs/development/python-modules/validators/default.nix
+++ b/pkgs/development/python-modules/validators/default.nix
@@ -12,6 +12,7 @@
 buildPythonPackage rec {
   pname = "validators";
   version = "0.17.1";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
