From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.natsort: 7.1.1 -> 8.0.0
Date: Mon, 29 Nov 2021 11:53:53 +0000
Message-ID: <145148.c981564079@nixpkgs.nixlore.dev>
In-Reply-To: <145148@nixpkgs.nixlore.dev>
References: <145148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145148#issuecomment-981564079
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff, contrary to what's the commit message says, neither the `version` nor the `sha256` of `natsort` have been updated.
Unfortunately, fixing this does not fix https://github.com/rndusr/stig/issues/214

```diff
diff --git a/pkgs/development/python-modules/natsort/default.nix b/pkgs/development/python-modules/natsort/default.nix
index 0aad9299f5b..a6c91323695 100644
--- a/pkgs/development/python-modules/natsort/default.nix
+++ b/pkgs/development/python-modules/natsort/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "natsort";
-  version = "7.1.1";
+  version = "8.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "00c603a42365830c4722a2eb7663a25919551217ec09a243d3399fa8dd4ac403";
+    sha256 = "sha256-oKT9ca7iCm1kjaYeARgKY/cmjmmYPQRAvTrYDvG6aYE=";
   };
 
   propagatedBuildInputs = [
```
