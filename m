From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskellPackages.patch-image
Date: Tue, 22 Aug 2023 21:15:14 +0000
Message-ID: <250836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250836
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`haskellPackages.patch-image` cannot be built with GHC-9.4 anymore because of a GHC-9.4 bug that lets build of `llvm-tf` fail. The problem is fixed at Hackage, but it requires a major version bump of `llvm-tf`, `llvm-extra`, `llvm-dsl`, `knead`, `synthesizer-llvm`. What can I do to upgrade these?

https://hydra.nixos.org/build/230970343/nixlog/1

### Notify maintainers

@sternenseemann @maralorn

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-25-amd64, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250836
