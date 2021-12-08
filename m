From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Bibata cursors update
Date: Wed, 08 Dec 2021 01:41:16 +0000
Message-ID: <149496.rc764487617@nixpkgs.nixlore.dev>
In-Reply-To: <149496.patch.2d91877c3778@nixpkgs.nixlore.dev>
References: <149496@nixpkgs.nixlore.dev> <149496.patch.2d91877c3778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149496#discussion_r764487617
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  postInstall = ''
> +    install -m644 clickgen/xcursorgen.so $out/${python.sitePackages}/clickgen/xcursorgen.so
> +  '';
> +
> +  # Tests fail with ${bitmap_error}.
> +  # Application works normally if tests are disabled
> +  doCheck = false;

With this patch the test seems to work fine:

```patch
diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
index 141fd4569b5..a85cee778b0 100644
--- a/pkgs/development/python-modules/clickgen/default.nix
+++ b/pkgs/development/python-modules/clickgen/default.nix
@@ -6,6 +6,7 @@
 , libXcursor
 , libpng
 , python
+, pytestCheckHook
 }:

 buildPythonPackage rec {
@@ -29,9 +30,7 @@ buildPythonPackage rec {
     install -m644 clickgen/xcursorgen.so $out/${python.sitePackages}/clickgen/xcursorgen.so
   '';

-  # Tests fail with ${bitmap_error}.
-  # Application works normally if tests are disabled
-  doCheck = false;
+  checkInputs = [ pytestCheckHook ];

   meta = with lib; {
     homepage = "https://github.com/ful1e5/clickgen";
```
