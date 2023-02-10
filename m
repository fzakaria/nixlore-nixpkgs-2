From: "snoopdouglas" <snoopdouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustup - OOM with 16GB RAM
Date: Fri, 10 Feb 2023 18:36:20 +0000
Message-ID: <215711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215711
X-GitHub-Login: snoopdouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build rustup

### Build log

https://gist.github.com/snoopdouglas/971a07fb0c3f7c8ce2e937356a9f3ec6

### Additional context

I'm running this on a system with 16GB RAM, no swap. Here's what System Monitor looked like just before the OOM:

![Screenshot from 2023-02-10 18-30-19](https://user-images.githubusercontent.com/4892574/218170357-f69ddee4-a3ec-4676-a310-d538ce7c7beb.png)

### Notify maintainers

@mic92

nb. @vcunat upgraded rustup to 1.25.2 yesterday.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
~ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.92, NixOS, 22.11 (Raccoon), 22.11.2483.49efda9011e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215711
