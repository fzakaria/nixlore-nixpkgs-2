From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virt-manager: add tests
Date: Thu, 20 May 2021 12:37:39 +0000
Message-ID: <123802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123802
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently full tests errors as:
```
Error: --disk /var,device=floppy,snapshot=no,perms=rw: Size must be specified for non existent volume 'var'
```
Logs: https://termbin.com/qlbjf

Creating /var using mkdir errors:
```
> mkdir: cannot create directory ‘/var’: Permission denied
```

On Matrix:
```
superherointj: How can I have /var folder when building a package?
symphorien: you can't by design
IIUC: you can't. What is your use case. If you build without sandboxing you will see the host /var.
symphorien: usually the builder passes --prefix=$out to ./configure so that the build system writes to $out/var instead
symphorien: you may use libredirect to fake that /var exists
```

As I failed to use [libredirect](https://nixos.wiki/wiki/Packaging/Quirks_and_Caveats), I'm proposing partial tests until a (better) solution is found.

## Partial Tests

After ignoring [ "tests/test_cli.py" "tests/test_disk.py" ] new errors appeared:
```
PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
```
Logs: https://termbin.com/esgv

After ignoring [  "tests/test_urldetect.py" "tests/test_checkprops.py" ] it passes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123802
base-commit: d2faff3f67f7d08db616afd91c48f94a9493f4f1
