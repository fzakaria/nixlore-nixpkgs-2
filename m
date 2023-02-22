From: "krostar" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: odoo (failure with python module 'werkzeug')
Date: Wed, 22 Feb 2023 11:33:57 +0000
Message-ID: <217671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217671
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I was trying to build a NixOS derivation containing odoo using
 ```nix
{
  services.odoo.enable = true;
}
```
### Build log
```console
# I have to use --impure because nix build must read NIXPKGS_ALLOW_INSECURE
# I have to use NIXPKGS_ALLOW_INSECURE because of Package ‘qtwebkit-5.212.0-alpha4’ in /nix/store/85nmy08mjhplkd3sspxjbik2pvihl1mf-source/pkgs/development/libraries/qt-5/qtModule.nix:72 is marked as insecure, refusing to evaluate.


NIXPKGS_ALLOW_INSECURE=1 nix build .#'nixosConfigurations."foo".config.system.build.toplevel' --impure
warning: Git tree '<USER>/<PATH>' is dirty
error: build of '/nix/store/rr5s3hbydbqkmd7z6jfnmpwrvg8q3hhy-python3.9-werkzeug-1.0.1.drv' on 'ssh-ng://remote-aarch64-linux-builder' failed: builder for '/nix/store/rr5s3hbydbqkmd7z6jfnmpwrvg8q3hhy-python3.9-werkzeug-1.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > E
       > E               Traceback (most recent call last):
       > E                 File "/nix/store/3sc7b24ygshri79bdbvz4n78rj6qsxa9-python3.9-werkzeug-1.0.1/lib/python3.9/site-packages/werkzeug/local.py", line 74, in __getattr__
       > E                   raise AttributeError(name)
       > E               ResourceWarning: unclosed file <_io.FileIO name=11 mode='rb+' closefd=True>
       >
       > /nix/store/rzbl7dlpbca7psv2idglh0apn27rclci-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/unraisableexception.py:78: PytestUnraisableExceptionWarning
       > =========================== short test summary info ============================
       > FAILED tests/test_local.py::test_local_stack - pytest.PytestUnraisableExcepti...
       > =========== 1 failed, 498 passed, 4 skipped, 19 deselected in 6.21s ============
       For full logs, run 'nix log /nix/store/rr5s3hbydbqkmd7z6jfnmpwrvg8q3hhy-python3.9-werkzeug-1.0.1.drv'.
error: builder for '/nix/store/rr5s3hbydbqkmd7z6jfnmpwrvg8q3hhy-python3.9-werkzeug-1.0.1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/mv6abdp14slkn1gsf6w2m509vr093c64-odoo-15.0.20220506.drv' failed to build
error: 1 dependencies of derivation '/nix/store/biir2kgya2jf1kg96b4f9fi46dw0bymr-unit-script-odoo-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ldbryha2z60y4hi6wd9ysvyd61jc14ib-unit-odoo.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jxa5r3nqz56yv58psnjn4gm04wz4xr1v-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7qf0cxnw1w8j0xlw1vaf5g3qpqd95fjm-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b7jykdqvdbqaxdy5s6zs0h8g3y5q5jlk-nixos-system-foo-22.11.20230220.e19f25b.drv' failed to build
```
[werkzeug derivation full log](https://gist.github.com/krostar/739d2c198be5330280a501b49911527d)

### Additional context

The flake output I built is a nixosConfiguration for the aarch64-linxu system, since I am running locally nix on darwin I am remote building to an aarch64-linux host.

### Notify maintainers

For odoo
- @mkg20001

For werkzeug
- @SuperSandro2000

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217671
