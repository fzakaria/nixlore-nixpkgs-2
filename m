From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /run/current-system/sw/bin/vim does not have a shebang
Date: Sun, 28 Aug 2022 11:42:19 +0000
Message-ID: <188615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188615
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The script behind `which vim` does not have a shebang.

This causes to break (for example):

```rust
// rust:
let out = std::process::Command::new("vim").output();
println!("out = {:?}", out);
```

to fail because "Exec format error".

I would say this is not a Rust issue. NixOS makes `which vim` to be a bash/sh script, so it should have a shebang!

### Steps To Reproduce
Steps to reproduce the behavior:
1. `head -n 1 $(which vim)`
2. check if it has a shebang
3. if not, try above rust snippet

### Expected behavior

`head -n 1 $(which vim)` returns a valid shebang

### Screenshots

![photo_2022-08-28_13-41-12](https://user-images.githubusercontent.com/427866/187072386-132ea3dd-c20b-4e7a-b76e-d9614f9f374e.jpg)

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.git.52527082ea2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/var/src/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188615
