From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.ansible-lint: 5.0.2 -> 5.0.8
Date: Fri, 14 May 2021 00:53:48 +0000
Message-ID: <122442.c840921932@nixpkgs.nixlore.dev>
In-Reply-To: <122442@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442#issuecomment-840921932
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why the wheel is created and why it has no proper version is that the nativeBuildInputs are missing setuptools-scm.

https://github.com/ansible-community/ansible-lint/blob/v5.0.8/pyproject.toml#L1-L8

Also for some reason I missed `python` in `buildInputs`, that looks unnecessary.

```diff
diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index c6d66bc5315..d0df1119baf 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , isPy27
 , fetchPypi
-, python
+, setuptools-scm
 , ansible
 , enrich
 , flaky
@@ -27,7 +27,9 @@ buildPythonPackage rec {
     sha256 = "sha256-tnuWKEB66bwVuwu3H3mHG99ZP+/msGhMDMRL5fyQgD8=";
   };
 
-  buildInputs = [ python ];
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
 
   propagatedBuildInputs = [
     ansible
```

which results in this:

```
❯ ./result/bin/ansible-lint --version
ansible-lint 5.0.8 using ansible 2.9.21
```
