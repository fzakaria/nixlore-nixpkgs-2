From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-jwt: init at 1.3.1
Date: Mon, 20 Feb 2023 00:25:58 +0000
Message-ID: <216873.c1436147302@nixpkgs.nixlore.dev>
In-Reply-To: <216873@nixpkgs.nixlore.dev>
References: <216873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216873#issuecomment-1436147302
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggesting some changes:
```diff
diff --git a/pkgs/development/python-modules/python-jwt/default.nix b/pkgs/development/python-modules/python-jwt/default.nix
index bc41315ba05..b6c6804f43b 100644
--- a/pkgs/development/python-modules/python-jwt/default.nix
+++ b/pkgs/development/python-modules/python-jwt/default.nix
@@ -4,7 +4,8 @@
 , pythonOlder
 , cryptography
 , freezegun
-, pytest
+, pytestCheckHook
+, pytest-cov
 }:
 
 buildPythonPackage rec {
@@ -20,14 +21,27 @@ buildPythonPackage rec {
     sha256 = "sha256-N1J8yBVX/O+92cRp+q2gA2cFsd+C7JjUR9jo0VGoINg=";
   };
 
-  nativeCheckInputs = [ pytest freezegun ];
-  propagatedBuildInputs = [ cryptography ];
+  postPatch = ''
+    # pytest-flake8 is incompatible flake8 6.0.0 and currently unmaintained
+    substituteInPlace setup.cfg --replace "--flake8" ""
+  '';
+
+  propagatedBuildInputs = [
+    cryptography
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    freezegun
+    pytest-cov
+  ];
 
   pythonImportsCheck = [ "jwt" ];
 
   meta = with lib; {
     description = "JSON Web Token library for Python 3";
     homepage = "https://github.com/GehirnInc/python-jwt";
-    license = "Apache-2.0";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
   };
 }
```
