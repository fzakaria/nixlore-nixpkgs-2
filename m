From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After zlib 1.2.12 upgrade, rustc spams '-zlib-1.2.12/lib/libz.so.1: no version information available'
Date: Sat, 02 Apr 2022 19:08:20 +0000
Message-ID: <166957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166957
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The zlib upgrade to 1.2.12 seems to cause some sort of issue that causes rustup-downloaded rustc to output "libz.so.1: no version information available" messages when compiling.

### Steps To Reproduce
```
# rm -rf ~/.rustup
# rustup install nightly-2022-03-22 --force
# rustup default nightly-2022-03-22
# cargo new --bin delete
     Created binary (application) `delete` package
# cd delete
# cargo build
   Compiling delete v0.1.0 (/home/at/trash/delete)
/home/at/.rustup/toolchains/nightly-2022-03-22-x86_64-unknown-linux-gnu/bin/rustc: /nix/store/9vdc8d0gfmjzb0bqp7xyzjba69azqs9b-zlib-1.2.12/lib/libz.so.1: no version information available (required by /home/at/.rustup/toolchains/nightly-2022-03-22-x86_64-unknown-linux-gnu/lib/libLLVM-14-rust-1.61.0-nightly.so)
    Finished dev [unoptimized + debuginfo] target(s) in 0.57s
```
(nightly-2022-04-02 does this too.)

### Expected behavior

lack of "no version information available" messages as before

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.109, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166957
