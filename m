From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipfshttpclient is broken on master
Date: Fri, 05 Aug 2022 20:13:01 +0000
Message-ID: <185294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185294
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `ipfshttpclient`

### Build log
Interesting chunks:
```
FAILED test/functional/test_block.py::test_put - AssertionError: assert 'bafk...
FAILED test/functional/test_repo.py::test_gc - AssertionError: assert 'QmNXW2...
FAILED test/functional/test_unstable.py::test_log_tail - ipfshttpclient.excep...
FAILED test/functional/test_unstable.py::test_refs_local_1 - AssertionError: ...
FAILED test/functional/test_unstable.py::test_refs_local_2 - AssertionError: ...
```

Full log: https://clbin.com/S7Rbk

### Additional context
I do not know if those are new tests which should be handled, etc.

### Notify maintainers

@mguentner @Luflosi 

### Metadata
This was run against ff4f69a15872c3bf03dec13f6f1403ee3eaa9374 of this repository.

FWIW, `nix-info -m` :
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon), 22.11pre389925.a5c867d9fe9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"home-manager, nixos, sops-nix"`
 - channels(raito): `"home-manager, nixgl, nixpkgs-21.11pre319254.b5182c214fa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185294
