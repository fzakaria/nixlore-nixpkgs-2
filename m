From: "flexwie" <flexwie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: azure-cli
Date: Tue, 19 Sep 2023 07:52:54 +0000
Message-ID: <256050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256050
X-GitHub-Login: flexwie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. add `azure-cli` to your shell or home-manager configuration.
2. Build

### Build log
```
error: builder for '/nix/store/4lid9k6f945w6pqkqa4fzag6yr98j6hi-python3.10-fabric-3.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/pxz18izhy02l1hvkqy1pl8p0d3ini86h-python3.10-fabric-3.0.0/lib/python3.10/site-packages/fabric/__init__.py", line 3, in <module>
       >     from .connection import Config, Connection
       >   File "/nix/store/pxz18izhy02l1hvkqy1pl8p0d3ini86h-python3.10-fabric-3.0.0/lib/python3.10/site-packages/fabric/connection.py", line 9, in <module>
       >     from decorator import decorator
       > ModuleNotFoundError: No module named 'decorator'
```
### Additional context

I tried to install the `decorator` package in my shell but that didn't help.

### Notify maintainers

@jonringer

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/flexwie/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256050
