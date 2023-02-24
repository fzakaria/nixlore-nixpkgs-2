From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: p3x-onenote error: attribute 'i686-linux' missing
Date: Fri, 24 Feb 2023 06:52:25 +0000
Message-ID: <217976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217976
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

For some reason i get this error.

https://gist.github.com/davidak/58b2ecbebf3de8c47f2abcbe9957e8fb

>error: attribute 'i686-linux' missing

if that platform is not supported upstream, you might want to disable it

### Steps To Reproduce

```
[davidak@gaming:~/code/nixpkgs]$ nix eval -f . p3x-onenote --argstr system i686-linux --show-trace
error: attribute 'i686-linux' missing

       at /home/davidak/code/nixpkgs/pkgs/applications/office/p3x-onenote/default.nix:7:10:

            6|
            7|   plat = {
             |          ^
            8|     aarch64-linux = "-arm64";
```

or

```
[davidak@gaming:~/code/nixpkgs]$ nix build -f . p3x-onenote --argstr system i686-linux --show-trace
error: attribute 'i686-linux' missing

       at /home/davidak/code/nixpkgs/pkgs/applications/office/p3x-onenote/default.nix:7:10:

            6|
            7|   plat = {
             |          ^
            8|     aarch64-linux = "-arm64";
```


### Expected behavior

no error

### Additional context

This blocks any i686-linux build on master and staging.

Seem to be caused by https://github.com/NixOS/nixpkgs/pull/201488.

>The upgrade dropped i386/i686 support,

https://github.com/NixOS/nixpkgs/pull/212308#issuecomment-1400959919

### Notify maintainers

@tiagolobocastro

cc @wamserma 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 22.11 (Raccoon), 22.11.2630.e6d5772f351`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217976
