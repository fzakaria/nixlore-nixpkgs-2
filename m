From: "verokarhu" <verokarhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk crashes on Apple M1
Date: Sat, 21 Aug 2021 08:58:40 +0000
Message-ID: <135045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135045
X-GitHub-Login: verokarhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running the unstable version of `google-cloud-sdk` on an M1 Mac results in the following error:

```
ERROR: gcloud crashed (MemoryError): Cannot allocate write+execute memory for ffi.callback(). You might be running on a system that prevents this. For more information, see https://cffi.readthedocs.io/en/latest/using.html#callbacks
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create shell.nix with following content:
```
with import (builtins.fetchTarball {
  name = "nixos-unstable";
  sha256 = "14szn1k345jfm47k6vcgbxprmw1v16n7mvyhcdl7jbjmcggjh4z7";
  url = "https://github.com/NixOS/nixpkgs/archive/253aecf69ed7595aaefabde779aa6449195bebb7.tar.gz";
}) {};

mkShell {
  buildInputs = [
    google-cloud-sdk
  ];
}
```
2. Run `nix-shell --run "gcloud info --run-diagnostics"`

### Expected behavior
Diagnostic information from gcloud is successfully printed.

### Notify maintainers
@iAmMrinal0
@pradyuman
@stephenmw
@zimbatm  

### Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.5.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(andreasm): `"home-manager-21.05, nixpkgs-21.11pre309670.253aecf69ed"`
 - nixpkgs: `/Users/andreasm/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135045
