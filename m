From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lilv python bindings not working (shared library not found)
Date: Thu, 24 Nov 2022 09:11:45 +0000
Message-ID: <202652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202652
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The lilv python bindings are not working (the shared library is not found)

### Steps To Reproduce
Steps to reproduce the behavior:
```console
nix-shell -p lilv python3 --run 'echo "import lilv" | python3'
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/gw2xsmi1sqs7dw185rhy5vycq4l2n2j7-lilv-0.24.12/lib/python3.9/site-packages/lilv.py", line 36, in <module>
    c = _LilvLib()
  File "/nix/store/gw2xsmi1sqs7dw185rhy5vycq4l2n2j7-lilv-0.24.12/lib/python3.9/site-packages/lilv.py", line 32, in __init__
    self.lib = CDLL("liblilv-0.so")
  File "/nix/store/0zzvjh5gnz0ny7ckilzyn9hmg5lypszf-python3-3.9.13/lib/python3.9/ctypes/__init__.py", line 374, in __init__
    self._handle = _dlopen(self._name, mode)
OSError: liblilv-0.so: cannot open shared object file: No such file or directory
```
### Expected behavior

The import statement should work!

### Additional context

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[fps@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.78, NixOS, 22.05 (Quokka), 22.05.4120.16f4e04658c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202652
