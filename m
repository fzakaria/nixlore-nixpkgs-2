From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.moddb a dependency of lutris on staging-next
Date: Fri, 06 Oct 2023 01:04:10 +0000
Message-ID: <259290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259290
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build python311Packages.moddb

### Build log

https://hydra.nixos.org/build/237091074/nixlog/2
```
ImportError: cannot import name 'RequestRate' from 'pyrate_limiter' (/nix/store/ihs3g4hh44yl0fqhxm2f8rzvyjfmcwgk-python3.11-pyrate-limiter-3.1.0/lib/python3.11/site-packages/pyrate_limiter/__init__.py)
```
### Additional context

Upstream issue https://github.com/ClementJ18/moddb/issues/36
```nix
  postPatch = ''
    # RequestRate in pyrate-limiter has been renamed to Rate
    substituteInPlace moddb/{client.py,utils.py} \
      --replace "RequestRate" "Rate"
  '';
```
Did not work
`python3.11-moddb> AttributeError: 'Rate' object has no attribute 'now'`

### Notify maintainers

@Kranzes @Madouura

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259290
