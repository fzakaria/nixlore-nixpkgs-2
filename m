From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python310Packages.debugpy
Date: Fri, 05 May 2023 03:51:38 +0000
Message-ID: <230030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230030
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`python310Packages.debugpy` fails to build on `nixos-unstable` right now. The first bad commit is 2f5f736c2cf82f62752b86b5b16344829051dd7b.

```
nix build github:NixOS/nixpkgs/2f5f736c2cf82f62752b86b5b16344829051dd7b#python310Packages.debugpy
```

### Build log

```
error: builder for '/nix/store/gb5vw2b9kql6w31ddls480dc6zxk3004-python3.10-debugpy-1.6.7.drv' failed with exit code 1;
       last 10 log lines:
       >               sysconfig.get_path('purelib'): /nix/store/412d25bdawy2idxfpnis8vjcm8cz2ag7-python3-3.10.11/lib/python3.10/site-packages
       >               sysconfig.get_path('platlib'): /nix/store/412d25bdawy2idxfpnis8vjcm8cz2ag7-python3-3.10.11/lib/python3.10/site-packages
       >               sysconfig.get_path('include'): /nix/store/412d25bdawy2idxfpnis8vjcm8cz2ag7-python3-3.10.11/include/python3.10
       >               sysconfig.get_path('scripts'): /nix/store/412d25bdawy2idxfpnis8vjcm8cz2ag7-python3-3.10.11/bin
       >               sysconfig.get_path('data'): /nix/store/412d25bdawy2idxfpnis8vjcm8cz2ag7-python3-3.10.11
       >               os.__file__: /nix/store/412d25bdawy2idxfpnis8vjcm8cz2ag7-python3-3.10.11/lib/python3.10/os.py
       >               threading.__file__: /nix/store/412d25bdawy2idxfpnis8vjcm8cz2ag7-python3-3.10.11/lib/python3.10/threading.py
       >               debugpy.__file__: /nix/store/v9cqix1lvi3iwjpfc2vdzyjww41icjx0-python3.10-debugpy-1.6.7/lib/python3.10/site-packages/debugpy/__init__.py
       >
       > /nix/store/kk3qbkyrski18j8fwrpd5dgvplbdz7b2-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/gb5vw2b9kql6w31ddls480dc6zxk3004-python3.10-debugpy-1.6.7.drv'.
```

### Notify maintainers

@kira-bruneau

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230030
