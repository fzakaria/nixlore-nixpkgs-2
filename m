From: "paholg" <paholg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Tue, 25 Jan 2022 17:35:58 +0000
Message-ID: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739
X-GitHub-Login: paholg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am using Nix on Ubuntu 21.10, which includes libc 2.34. When compiling various rust crates, the following error occurs:

```
error: /nix/store/s9qbqh7gzacs7h68b2jfmn9l6q4jwfjz-glibc-2.33-59/lib/libc.so.6: version `GLIBC_2.34' not found (required by /home/paho/git/tokio/target/debug/deps/libasync_stream_impl-7e8fca6e07c3864d.so)
```

I am not certain whether this is a bug, or expected behavior, but I can't for the life of me figure out why the compiler is using nix's libc and not the system one (which is the required version).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Ubuntu 21.10
2. Install nix
3. Install rust
4. Try to compile e.g. tokio:

```
git clone https://github.com/tokio-rs/tokio
cd tokio
cargo build
```

### Expected behavior

Rust uses the system libc and compiles without complaint.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-1011-aws, Ubuntu, 21.10 (Impish Indri)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixpkgs-22.05pre348193.a3d847c3bd3"`
 - channels(paho): `"home-manager, nixgl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156739
