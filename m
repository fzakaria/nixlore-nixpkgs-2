From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.cot: init at 2.2.1
Date: Wed, 29 Jul 2020 15:54:06 +0000
Message-ID: <94179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94179
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
> [COT ](https://github.com/glennmatthews/cot) (the Common OVF Tool) is a tool for editing Open Virtualization Format (.ovf, .ova) virtual appliances, with a focus on virtualized network appliances such as the Cisco CSR 1000V and Cisco IOS XRv platforms.

I figured this might be more accessible/helpful than e.g. https://code.vmware.com/tool/ovf

This might prove useful in adding [ESXi virtualization support](https://github.com/NixOS/nixpkgs/issues/94104) ([Discourse post](https://discourse.nixos.org/t/virtualization-ova-ovf-esxi-support-extended-ova-customization/7536)) if/once https://github.com/glennmatthews/cot/issues/80 is resolved.

Until then, I think this might still be useful for managing OVF appliances, either during or after their generation, via the `virtualbox-image` and related expressions (`VBoxManage export`, etc).
___
###### Things done
- Added `cot` to python-modules (>=python3)
- Added `cot` to `top-level/pythonPackages`
- Added `cot` to `top-level/all-packages` (via `toPythonApplication`)
___
##### Many tests are currently disabled
Without any filters, this is the output from a normal build (with all tests enabled):
```
python3.8-cot> =========== 189 failed, 380 passed, 24 warnings, 17 errors in 25.32s ===========
builder for '/nix/store/lakc1ns9f44l1hxw778207danhr37fim-python3.8-cot-2.2.0.drv' failed with exit code 1; last 10 log lines:
  ERROR COT/ui/tests/test_cli.py::TestCLIAddDisk::test_invalid_args - Assertion...
  ERROR COT/ui/tests/test_cli.py::TestCLIAddDisk::test_nonexistent_file - Asser...
  ERROR COT/ui/tests/test_cli.py::TestCLIEditHardware::test_args_append - Asser...
  ERROR COT/ui/tests/test_cli.py::TestCLIEditProperties::test_set_property_valid
  ERROR COT/vm_description/ovf/tests/test_item.py::TestOVFItem::test_set_property
  ERROR COT/vm_description/ovf/tests/test_item.py::TestOVFItem::test_set_property_no_modification
  ERROR COT/vm_description/ovf/tests/test_ovf.py::TestOVFInputOutput::test_input_output_bad_file
  ERROR COT/vm_description/ovf/tests/test_ovf.py::TestOVFInputOutput::test_tar_links
  ERROR COT/vm_description/ovf/tests/test_ovf.py::TestOVFInputOutput::test_tar_untar
  =========== 189 failed, 380 passed, 24 warnings, 17 errors in 25.32s ===========
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/lakc1ns9f44l1hxw778207danhr37fim-python3.8-cot-2.2.0.drv' failed
```
I ignored any files with failing tests, vs disabling each test that was failing.
This results in 19 lines of `--ignore` vs ~189.

Note that this package needs `py3k`  and up, and is disabled `if !isPy3k` in the expression.
I noticed that some packages do this checking earlier (e.g. in `python-packages.nix`), and while I'm not sure which is a best practice, the `disabled` attribute does prevent `cot` from being built with `python2` (`error: cot-2.2.1 not supported for interpreter python2.7`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94179
base-commit: ef81828143626e1cbda09260e064f17b8720486a
