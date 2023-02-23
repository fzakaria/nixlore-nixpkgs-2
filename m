From: "smorci" <smorci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc cannot determine correct SYSROOT for setups with shared components from sysroots
Date: Thu, 23 Feb 2023 11:50:04 +0000
Message-ID: <217835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217835
X-GitHub-Login: smorci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`wasm-pack` cannot find the right `rustc` SYSROOT when using [rust-overlay](https://github.com/mozilla/nixpkgs-mozilla/blob/master/rust-overlay.nix)

### Expected behavior
Correct SYSROOT is used

### Additional context
The [changes](https://github.com/rust-lang/rust/commit/71a3a48ee52a5cbc3fa3e3e8d322ebeb97ed109f) that cause this bug were attempted to be [fixed](https://github.com/mozilla/nixpkgs-mozilla/commit/f6fe8508b0910b84b74c0e0bfa0ff8593e77d470)  but in some cases this doesn't seem to be enough. Here is a more detailed [explanation](https://github.com/rust-lang/rust/pull/103660#issuecomment-1307721558) why that could be happening.

Posting this here because this behaviour might get hardcoded into `rustc`

### Notify maintainers

@cstrahan @globin @Havvy

### Metadata
```console
 { nix-info } nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.11, NixOS, 23.05 (Stoat), 23.05pre453856.d917136f550`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(marci): `"home-manager-21.05.tar.gz"`
 - channels(root): `"agenix, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217835
