From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: whipper: FileNotFoundError when using `whipper cd rip`
Date: Wed, 02 Aug 2023 00:44:01 +0000
Message-ID: <246675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246675
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://github.com/whipper-team/whipper/issues/594

### Steps To Reproduce
`whipper cd rip`

### Expected behavior
Ripped CD

### Screenshots
```shell
$ whipper cd rip       
INFO:whipper.command.cd:using configured read offset 6
INFO:whipper.command.cd:checking device /dev/sr0
Traceback (most recent call last):
  File "/nix/store/rcbk5p4ykxy82xh4pjsb6iivj5bl4lvk-whipper-0.10.0/lib/python3.10/site-packages/whipper/extern/task/task.py", line 523, in c
    callable_task(*args, **kwargs)
  File "/nix/store/rcbk5p4ykxy82xh4pjsb6iivj5bl4lvk-whipper-0.10.0/lib/python3.10/site-packages/whipper/program/cdrdao.py", line 115, in _read
    self._done()
  File "/nix/store/rcbk5p4ykxy82xh4pjsb6iivj5bl4lvk-whipper-0.10.0/lib/python3.10/site-packages/whipper/program/cdrdao.py", line 153, in _done
    self.toc.parse()
  File "/nix/store/rcbk5p4ykxy82xh4pjsb6iivj5bl4lvk-whipper-0.10.0/lib/python3.10/site-packages/whipper/image/toc.py", line 202, in parse
    with open(self._path) as f:
FileNotFoundError: [Errno 2] No such file or directory: '/tmp/tmp0whbrp7t.cdrdao.read-toc.whipper.task'
CRITICAL:whipper.command.main:exception FileNotFoundError at /nix/store/rcbk5p4ykxy82xh4pjsb6iivj5bl4lvk-whipper-0.10.0/lib/python3.10/site-packages/whipper/image/toc.py:202: parse(): [Errno 2] No such file or directory: '/tmp/tmp0whbrp7t.cdrdao.read-toc.whipper.task'
Traceback (most recent call last):
  File "/nix/store/rcbk5p4ykxy82xh4pjsb6iivj5bl4lvk-whipper-0.10.0/lib/python3.10/site-packages/whipper/extern/task/task.py", line 523, in c
    callable_task(*args, **kwargs)
  File "/nix/store/rcbk5p4ykxy82xh4pjsb6iivj5bl4lvk-whipper-0.10.0/lib/python3.10/site-packages/whipper/program/cdrdao.py", line 115, in _read
    self._done()
  File "/nix/store/rcbk5p4ykxy82xh4pjsb6iivj5bl4lvk-whipper-0.10.0/lib/python3.10/site-packages/whipper/program/cdrdao.py", line 153, in _done
    self.toc.parse()
  File "/nix/store/rcbk5p4ykxy82xh4pjsb6iivj5bl4lvk-whipper-0.10.0/lib/python3.10/site-packages/whipper/image/toc.py", line 202, in parse
    with open(self._path) as f:
FileNotFoundError: [Errno 2] No such file or directory: '/tmp/tmp0whbrp7t.cdrdao.read-toc.whipper.task'
```

### Additional context
The original issue:
https://github.com/whipper-team/whipper/issues/594
The fix linked in the issue:
https://github.com/whipper-team/whipper/issues/594

So the fix seems to be either downgrade `cdrdao` to 1.2.4 or apply the patch listed in the arch repo.

### Notify maintainers
@emilazy 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.11 (Tapir), 23.11.20230713.e74e684`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(collin): `""`
 - channels(root): `"nixos-21.11.335130.386234e2a61"`
 - nixpkgs: `/nix/store/xckzwlwa4abf9r3b71fvlyk9889gfrl2-source`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246675
