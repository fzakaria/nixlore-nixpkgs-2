From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?fetchCargoTarball_fails_with_=E2=80=9Cgzip:_Cannot_exec:_No_suc?= =?utf-8?q?h_file_or_directory=E2=80=9D?=
Date: Thu, 06 Jan 2022 22:38:29 +0000
Message-ID: <153774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153774
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If I try to build a `buildRustProject` where the vendored dependencies are not available on cache.nixos.org, building them on my machine fails in the `installPhase` of `fetchCargoTarball`:

```
       > installing
       > tar (child): gzip: Cannot exec: No such file or directory
       > tar (child): Error is not recoverable: exiting now
       > tar: /nix/store/q1dy07and8y7g28hlnm64yf5mmmm8rim-solana-testnet-cli-1.9.2-vendor.tar.gz: Cannot write: Broken pipe
       > tar: Child returned status 2
       > tar: Error is not recoverable: exiting now
       For full logs, run 'nix log /nix/store/v7213glm17dbg8n925n5062dkssavkx5-solana-testnet-cli-1.9.2-vendor.tar.gz.drv'.
```

It is this command that fails: https://github.com/NixOS/nixpkgs/blob/952aa6f820ce6ec717425c54b5817c81aac279c5/pkgs/build-support/rust/fetch-cargo-tarball/default.nix#L75-L79

Changing `-czf` to `-cf` makes the problem go away, so the problem is really related to `gzip`. I also confirmed by adding a `stat $name` that the input directory exists.

I tried adding `gzip` to `nativeBuildInputs` of the `${name}-vendor.tar.gz` derivation, but that did not help either.

### Steps To Reproduce

For me it reproduces consistently so far with two different Rust packages. For example:
1. Open `pkgs/tools/text/ripgrep/default.nix`.
2. Add `cargoDepsName = "foo";` to ensure that you build the vendored dependencies instead of getting them from a cache.
3. Build `pkgs.ripgrep`.

But if these derivations did get built for cache.nixos.org in the first place, then probably it is not reproducibly broken? Could something from my system be interfering?

### Expected behavior
The derivation is built.

### Notify maintainers

@bhipple you seem to know a lot about `fetchCargoTarball`, do you have any clue how to debug this further?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.10-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/home/ruud/repos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153774
