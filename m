From: "PhotonQuantum" <PhotonQuantum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo-nextest 0.9.43 is failing
Date: Sun, 06 Nov 2022 02:01:17 +0000
Message-ID: <199803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199803
X-GitHub-Login: PhotonQuantum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *cargo-nextest*

### Build log
https://gist.github.com/PhotonQuantum/e3e43c0498640701e0720c2f92f380b6
also on hydra
https://hydra.nixos.org/build/197677320/nixlog/1

### Additional context
I guess this is caused by https://github.com/nextest-rs/nextest/commit/817ad5281b2594a31ae62f120454b7b0004e9ded in which nextest-runner upgraded its `uuid` dependency to `1.2.1`, while in the integration test the `uuid` version is left locked as `1.1.2`.
Maybe the vendor stage failed to pack two versions of `uuid` into the archive?

### Notify maintainers

@Ekleog @figsoda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - channels(lightquantum): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199803
