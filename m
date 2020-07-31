From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cot: init at 2.2.1
Date: Fri, 31 Jul 2020 21:34:23 +0000
Message-ID: <94179.rc463856931@nixpkgs.nixlore.dev>
In-Reply-To: <94179.rc462816204@nixpkgs.nixlore.dev>
References: <94179@nixpkgs.nixlore.dev> <94179.rc462816204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94179#discussion_r463856931
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  checkInputs = [ mock pytest ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # ignore files containing failing tests
> +    pytest \
> +      --ignore=COT/commands/tests/test_add_disk.py \

@jonringer Yeah, I noticed that at some point, and then found the hooks needed for the other libraries, but I wasn't able to determine what I needed to input to get `disabledTests` working properly.

Just using `pytestCheckHook` and `pytestFlagsArray` looks a bit nicer, anyhow.
I'm sure it would be even better if I got the `disabledTests` arguments right...

`pytestCheckHook` and `pytestFlagsArray`
``` diff
diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
index f6baef515f4..4a5da3204a4 100644
--- a/pkgs/development/python-modules/cot/default.nix
+++ b/pkgs/development/python-modules/cot/default.nix
@@ -1,7 +1,7 @@
 { stdenv, buildPythonPackage, fetchPypi, pythonOlder, isPy3k
 , argcomplete, colorlog, pyvmomi, requests, verboselogs
 , psutil, pyopenssl, setuptools
-, mock, pytest
+, mock, pytest-mock, pytestCheckHook
 }:

 buildPythonPackage rec {
@@ -18,35 +18,28 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ colorlog pyvmomi requests verboselogs pyopenssl setuptools ]
   ++ stdenv.lib.optional (pythonOlder "3.3") psutil;

-  checkInputs = [ mock pytest ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    # ignore files containing failing tests
-    pytest \
-      --ignore=COT/commands/tests/test_add_disk.py \
-      --ignore=COT/commands/tests/test_add_file.py \
-      --ignore=COT/commands/tests/test_edit_hardware.py \
-      --ignore=COT/commands/tests/test_edit_product.py \
-      --ignore=COT/commands/tests/test_edit_properties.py \
-      --ignore=COT/commands/tests/test_inject_config.py \
-      --ignore=COT/commands/tests/test_install_helpers.py \
-      --ignore=COT/commands/tests/test_remove_file.py \
-      --ignore=COT/disks/tests/test_disk_representation.py \
-      --ignore=COT/disks/tests/test_iso.py \
-      --ignore=COT/disks/tests/test_qcow2.py \
-      --ignore=COT/disks/tests/test_raw.py \
-      --ignore=COT/disks/tests/test_vmdk.py \
-      --ignore=COT/helpers/tests/test_helper.py \
-      --ignore=COT/helpers/tests/test_qemu_img.py \
-      --ignore=COT/tests/test_utilities.py \
-      --ignore=COT/ui/tests/test_cli.py \
-      --ignore=COT/vm_description/ovf/tests/test_item.py \
-      --ignore=COT/vm_description/ovf/tests/test_ovf.py
-    runHook postCheck
-  '';
-
+  checkInputs = [ mock pytest-mock pytestCheckHook ];
+  pytestFlagsArray = [
+     "--ignore=COT/commands/tests/test_add_disk.py"
+     "--ignore=COT/commands/tests/test_add_file.py"
+     "--ignore=COT/commands/tests/test_edit_hardware.py"
+     "--ignore=COT/commands/tests/test_edit_product.py"
+     "--ignore=COT/commands/tests/test_edit_properties.py"
+     "--ignore=COT/commands/tests/test_inject_config.py"
+     "--ignore=COT/commands/tests/test_install_helpers.py"
+     "--ignore=COT/commands/tests/test_remove_file.py"
+     "--ignore=COT/disks/tests/test_disk_representation.py"
+     "--ignore=COT/disks/tests/test_iso.py"
+     "--ignore=COT/disks/tests/test_qcow2.py"
+     "--ignore=COT/disks/tests/test_raw.py"
+     "--ignore=COT/disks/tests/test_vmdk.py"
+     "--ignore=COT/helpers/tests/test_helper.py"
+     "--ignore=COT/helpers/tests/test_qemu_img.py"
+     "--ignore=COT/tests/test_utilities.py"
+     "--ignore=COT/ui/tests/test_cli.py"
+     "--ignore=COT/vm_description/ovf/tests/test_item.py"
+     "--ignore=COT/vm_description/ovf/tests/test_ovf.py"
+    ];

   # argparse is part of the standardlib
   prePatch = ''
```
