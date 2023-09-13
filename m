From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Wed, 13 Sep 2023 07:31:50 +0000
Message-ID: <253711.c1717097557@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#issuecomment-1717097557
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full error message on darwin (aarch64 and x86_64):
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: ratarmount
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/m4kmky8ay96qwyakxjmj1idcvrdmvb9k-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/n039cs38bkhm65lch71ibwhyll3jb3il-python3.10-ratarmount-0.14.0/lib/python3.10/site-packages/ratarmount.py", line 25, in <module>
    import fuse
  File "/nix/store/zzs0rqxzr0x30xlc9gl00ddgbrlns7ar-python3.10-fusepy-3.0.1/lib/python3.10/site-packages/fuse.py", line 115, in <module>
    raise EnvironmentError('Unable to find libfuse')
OSError: Unable to find libfuse
error: builder for '/nix/store/rjpnz5chcm8yfgby7pqw17dwhz5c49kp-python3.10-ratarmount-0.14.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/n039cs38bkhm65lch71ibwhyll3jb3il-python3.10-ratarmount-0.14.0/lib/python3.10/site-packages/ratarmount.py", line 25, in <module>
       >     import fuse
       >   File "/nix/store/zzs0rqxzr0x30xlc9gl00ddgbrlns7ar-python3.10-fusepy-3.0.1/lib/python3.10/site-packages/fuse.py", line 115, in <module>
       >     raise EnvironmentError('Unable to find libfuse')
       > OSError: Unable to find libfuse
       For full logs, run 'nix log /nix/store/rjpnz5chcm8yfgby7pqw17dwhz5c49kp-python3.10-ratarmount-0.14.0.drv'.
```
I don't see how I can fix that. I can't be the first one with this problem. I get the feeling that all other similar fuse or fusepy packages simply do not test with libfuse during the nix checks and maybe only do some internal tests.

 - [gitfs](https://github.com/NixOS/nixpkgs/blob/a8a580e5c5f777d4d8066ac041dd8578adf33420/pkgs/tools/filesystems/gitfs/default.nix#L29) depends on fusepy and disables checks altogether, it seems.
 - [catcli](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/catcli/default.nix) depends on fusepy and runs pytest but I think all those tests avoid importing fusepy.
 - ...

I will simply remove the import test for ratarmount. The smaller tests should run fine because they could basically be moved into the ratarmountcore unit tests.
