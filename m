From: "jjant" <jjant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust-analyzer's wrapper shouldn't set `RUST_SRC_PATH`
Date: Tue, 24 Jan 2023 14:46:37 +0000
Message-ID: <212439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212439
X-GitHub-Login: jjant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
RA's wrapper sets `RUST_SRC_PATH` by default to a location inside the nix store: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/rust/rust-analyzer/wrapper.nix#L14.
This causes various issues because RA tries to modify these sources by running commands like `cargo metadata` in the nix store path, which is read only.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up your editor's LSP client
2. `nix shell nixpkgs#rust-analyzer`
3. Use "Go to definition" on a Rust std type like `Vec`
4. See RA fail with an error about write permissions after trying to run `cargo metadata`

### Expected behavior
RA uses the system-installed rust library path.

### Screenshots
![image](https://user-images.githubusercontent.com/15112080/214325966-da922454-e7e2-466f-8036-264c23882a2b.png)

### Additional context
You can work around this with `export RUST_SRC_PATH=` in your shell config.

### Notify maintainers
@oxalica

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/5fy4w603l6ay6aifv142wlclsakmg0wv-nix-info
copying path '/nix/store/5fy4w603l6ay6aifv142wlclsakmg0wv-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.225-139.416.amzn2int.aarch64, Amazon Linux, 2, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(jjantdev): `"nixpkgs"`
 - nixpkgs: `/home/jjantdev/.local/share/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212439
