From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `darwin.linux-builder` is not available in the channels
Date: Wed, 27 Sep 2023 18:09:39 +0000
Message-ID: <257686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257686
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build a `nix-darwin` with `nix.linux-builder.enable = true`
2. get a build error `error: a 'aarch64-linux' with features {} is required to build` ...,

### Build log
```
error: a 'aarch64-linux' with features {} is required to build '/nix/store/lk8i8sflk65q5i8lx3xa7xka3pkqd7qp-append-initrd-secrets.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}

```
### Additional context

The linux builder is crucial for bootstrapping the capability to build linux derivations on macOS.
It should always be available in the relevant channels to prevent this error.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257686
