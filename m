From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The gdb package on darwin contains no binaries
Date: Mon, 29 Nov 2021 23:09:17 +0000
Message-ID: <147953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147953
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `gdb` package on `aarch64-darwin` as built by hydra and also by my macbook does not contain any binaries or even a `bin` directory. From looking at the build log it seems to build a number of relevant libraries but never builds the `gdb` binary. The build still succeeds and leaves a package with just a `nix-support` and `share` directory. The logs say this:

```
checking for isl 0.15 or later... no
required isl version is 0.15 or later
*** This configuration is not supported in the following subdirectories:
     zlib readline gdbserver gdb sim
```

Adding `isl` (version 0.20) to the `buildInputs` still results in the above message.

### Steps to reproduce

Run `nix-build -A gdb` on a darwin machine. I don't know if this is `aarch64`-specific yet.

## Technical details

 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-21.11pre333180.98747f27ecf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147953
