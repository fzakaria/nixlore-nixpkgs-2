From: "yvan-sraka" <yvan-sraka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?`ormolu-0.5.0.1`_broken_=E2=80=A6?=
Date: Sat, 07 Jan 2023 00:02:38 +0000
Message-ID: <209397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209397
X-GitHub-Login: yvan-sraka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`nix-shell -p ormolu` with current `nixpkgs-unstable`, will produce error:

```
error: cycle detected in build of '/nix/store/mn4cj42d5b99i1iky0k6z0iq0m8jwrix-ormolu-0.5.0.1.drv' in the references of output 'bin' from output 'out'
```

### Build log

https://gist.github.com/c0207dde2cda91d1883fb6c1e4815b2a

### Additional context

The content of [`/nix/store/mn4cj42d5b99i1iky0k6z0iq0m8jwrix-ormolu-0.5.0.1.drv`](https://github.com/tweag/ormolu/files/10364151/mn4cj42d5b99i1iky0k6z0iq0m8jwrix-ormolu-0.5.0.1.drv.txt) produced.

### Notify maintainers

Cross-posted here: https://github.com/tweag/ormolu/issues/965

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
yvan@Butternut ~ % nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(yvan): `"darwin, home-manager, nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/yvan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209397
