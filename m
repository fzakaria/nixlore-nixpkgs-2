From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trezor-suite: ERR_CERT_AUTHORITY_INVALID
Date: Mon, 01 Mar 2021 13:22:41 +0000
Message-ID: <114749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114749
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running trezor-suite, it shows this error:
```
2021-03-01T13:05:12.455Z - ERROR(auto-updater): An error happened: Error: net::ERR_CERT_AUTHORITY_INVALID
2021-03-01T13:05:12.552Z - ERROR(console-log): auto-updater Error: Uncaught Error: net::ERR_CERT_AUTHORITY_INVALID - file:///_next/static/chunks/pages/_app-bcc300a3dd226ea8c0ab.js:1
```
I think adding pkgs.cacerts to `extraPkgs` as described [here in the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#ssec-pkgs-appimageTools-wrapping) might fix this, but I wanted to have some feedback first as I don't have a way to test it as the error only comes up with the cached package.

**To Reproduce**
Steps to reproduce the behavior:
1. install via configuration.nix or in user profile
2. run `trezor-suite` or start with `.desktop` file

**Additional context**
It runs fine when I build it on my machine with `nix-build -A trezor-suite`, but not when running the hydra-built package

**Notify maintainers**

@prusnak

**Metadata**
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.17, NixOS, 20.09.20210222.6c49557 (Nightingale)`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114749
