From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tests.trivial-builders.references fails to build: The option `meta.description' does not exist
Date: Sun, 04 Dec 2022 11:14:56 +0000
Message-ID: <204456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204456
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `tests.trivial-builders.references`

### Build log
```console
$ nix-build --no-out-link -A tests.trivial-builders.references
error: The option `meta.description' does not exist. Definition values:
       - In `makeTest parameters': "Run the Nixpkgs trivial builders tests"
(use '--show-trace' to show detailed location information)
```
### Additional context
Building against the master branch commit cee75d23a9825985cad20b0deaac752766f6725c.

`nix build -A tests.trivial-builders.references` is the instructed way to build the tests by [`pkgs/build-support/trivial-builders/test/references.nix`](https://github.com/NixOS/nixpkgs/blob/cee75d23a9825985cad20b0deaac752766f6725c/pkgs/build-support/trivial-builders/test/references.nix).

The error might be caused by the attribute `meta` specified in the above file. I think it's a bug of the builder `nixosTest` since adding the `meta` attributes should be encouraged and that the builder should handle it properly.

### Notify maintainers

@roberth

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204456
