From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.returns: init at 0.19.0
Date: Mon, 20 Feb 2023 00:54:17 +0000
Message-ID: <212049.c1436156443@nixpkgs.nixlore.dev>
In-Reply-To: <212049@nixpkgs.nixlore.dev>
References: <212049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212049#issuecomment-1436156443
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried with 
```diff
diff --git a/pkgs/development/python-modules/returns/default.nix b/pkgs/development/python-modules/returns/default.nix
index 6c19e411f29..79b8c55e8ef 100644
--- a/pkgs/development/python-modules/returns/default.nix
+++ b/pkgs/development/python-modules/returns/default.nix
@@ -7,7 +7,7 @@
 , hypothesis
 , mypy
 , poetry-core
-, pytest
+, pytestCheckHook
 , pytest-aio
 , pytest-cov
 , pytest-mypy
@@ -39,27 +39,16 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    anyio
-    curio
-    httpx
-    hypothesis
-    mypy
-    pytest
-    pytest-aio
+    pytestCheckHook
     pytest-cov
     pytest-mypy
     pytest-mypy-plugins
-    pytest-subtests
+    hypothesis
     setuptools
-    trio
+    anyio
+    httpx
   ];
 
-  # disabled due to error with coverage
-  doCheck = false;
-  # checkPhase = ''
-  #   py.test tests
-  # '';
-
   meta = with lib; {
     description = "Make your functions return something meaningful, typed, and safe!";
     homepage = "returns.rtfd.io";
```

Got
```
====== 783 failed, 1106 passed, 4 xfailed, 28 errors in 747.65s (0:12:27) ======
```
