From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.armv7l-hf-multiplatform.fail2ban`
Date: Mon, 24 Jul 2023 21:54:48 +0000
Message-ID: <243132.c1648679885@nixpkgs.nixlore.dev>
In-Reply-To: <243132@nixpkgs.nixlore.dev>
References: <243132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243132#issuecomment-1648679885
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after applying
```diff
commit b7b911530adf8df23b8d323eb417fbef234a1a2e
Author: Artturin <Artturin@artturin.com>
Date:   Tue Jul 25 00:33:24 2023 +0300

    fail2ban: Fix cross

diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
index 780f1b4dfb0c..a3ebec571e0d 100644
--- a/pkgs/tools/security/fail2ban/default.nix
+++ b/pkgs/tools/security/fail2ban/default.nix
@@ -25,7 +25,7 @@ python3.pkgs.buildPythonApplication rec {
     ];
 
   preConfigure = ''
-    patchShebangs fail2ban-2to3
+    patchShebangs --build fail2ban-2to3
     ./fail2ban-2to3
 
     for i in config/action.d/sendmail*.conf; do
@@ -43,7 +43,7 @@ python3.pkgs.buildPythonApplication rec {
     substituteInPlace setup.py --replace /usr/share/doc/ share/doc/
 
     # see https://github.com/NixOS/nixpkgs/issues/4968
-    ${python3.interpreter} setup.py install_data --install-dir=$out --root=$out
+    ${python3.pythonForBuild.interpreter} setup.py install_data --install-dir=$out --root=$out
   '';
 
   postInstall =
```
it fails with
```
error: output '/nix/store/pq9b4xfv5gaw236rw9qwzzrzjk84wvrj-fail2ban-1.0.2-aarch64-unknown-linux-gnu' is not allowed to refer to the following paths:
```
applying
```diff
diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
index 780f1b4dfb0c..c661e507e58f 100644
--- a/pkgs/tools/security/fail2ban/default.nix
+++ b/pkgs/tools/security/fail2ban/default.nix
@@ -25,7 +25,9 @@ python3.pkgs.buildPythonApplication rec {
     ];
 
   preConfigure = ''
-    patchShebangs fail2ban-2to3
+    substituteInPlace fail2ban-2to3 \
+      --replace "2to3" "${python3.pythonForBuild}/bin/2to3"
+    patchShebangs --build fail2ban-2to3
     ./fail2ban-2to3
 
     for i in config/action.d/sendmail*.conf; do
@@ -43,7 +45,7 @@ python3.pkgs.buildPythonApplication rec {
     substituteInPlace setup.py --replace /usr/share/doc/ share/doc/
 
     # see https://github.com/NixOS/nixpkgs/issues/4968
-    ${python3.interpreter} setup.py install_data --install-dir=$out --root=$out
+    ${python3.pythonForBuild.interpreter} setup.py install_data --install-dir=$out --root=$out
   '';
 
   postInstall =
```
Fails with the same error, So my PR does not cause it.

Building with `nix build --impure --expr 'with import ./. {}; pkgsCross.aarch64-multiplatform.fail2ban.overrideAttrs { disallowedReferences = [ ]; }'` allows us to debug
```
$ nix why-depends $(chase result) "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12" --all --precise
/nix/store/n63mh8r2afrwvznlb7wvkfi186bs9f3s-fail2ban-1.0.2-aarch64-unknown-linux-gnu
    → /nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12
└───bin/fail2ban-python: …nd._edata.GLIBC_2.34./nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib:/nix/store/…
```
