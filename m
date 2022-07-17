From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nanomsg: Malformed pkg-config file
Date: Sun, 17 Jul 2022 08:08:43 +0000
Message-ID: <181812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181812
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon inspection of the built  `nanomsg.pc` file in the package, I see that both `prefix` and `libdir` start with an absolute Nix path. This makes the library unusable through `pkg-config`, required for example by [Criterion](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/criterion/default.nix).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build project which requires `nanomsg` through `pkg-config`
2. It tries to include `/nix/store/xx-nanomsg//nix/store/xx-nanomsg/lib` and fails.

### Expected behavior
It includes `/nix/store/xx-nanomsg/lib` and builds correctly.

### Additional context
Add any other context about the problem here.

### Notify maintainers
No maintainer field in package file, git blame is full of broad mainenance commits.

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.9-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(karim): `"git-goodies, nixgl, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/karim/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181812
