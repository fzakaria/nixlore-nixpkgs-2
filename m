From: "Niki4tap" <Niki4tap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: It is too easy to feed wrong hash into `fetchpatch`
Date: Wed, 16 Aug 2023 22:46:31 +0000
Message-ID: <249641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249641
X-GitHub-Login: Niki4tap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`fetchpatch` is weird. I have produced at least 3 different hashes out of it from the same url, and I'm fairly sure the remote file did not change.

### Steps To Reproduce
In general, just try to use the same patch in a variety of different contexts (I have no idea how this works), and it will produce different hashes.

Steps to reproduce the behavior:
1. Pray to nix gods

2. Try to reproduce the commands in the screenshot, or
```nix
# In nix repl, try:

:l <nixpkgs>

:b pkgs.fetchpatch {url = "https://dwm.suckless.org/patches/steam/dwm-steam-6.2.diff"; sha256 = "1ld1z3fh6p5f8gr62zknx3axsinraayzxw3rz1qwg73mx2zk5y1f";}

# Should succeed, although the hash for it is from unprocessed patch (nix-prefetch-url)

# Then try:

:b pkgs.dwm.overrideAttrs(oldAttrs: rec {patches = [(pkgs.fetchpatch {url ="https://dwm.suckless.org/patches/steam/dwm-steam-6.2.diff"; sha256 = "1ld1z3fh6p5f8gr62zknx3axsinraayzxw3rz1qwg73mx2zk5y1f";})];})

# Should fail, with mismatched hash on the patch

# Replace the hash and try again:

:b pkgs.dwm.overrideAttrs(oldAttrs: rec {patches = [(pkgs.fetchpatch {url ="https://dwm.suckless.org/patches/steam/dwm-steam-6.2.diff"; sha256 = "sha256-f3lffBjz7+0Khyn9c9orzReoLTqBb/9gVGshYARGdVc=";})];})

# Should succeed, and produce a processed patch

# Try the first step again:

:b pkgs.fetchpatch {url = "https://dwm.suckless.org/patches/steam/dwm-steam-6.2.diff"; sha256 = "1ld1z3fh6p5f8gr62zknx3axsinraayzxw3rz1qwg73mx2zk5y1f";}

# This should fail now, with hash mismatch like the previous
# I have no idea why
```
### Expected behavior
Calls to `fetchpatch` with different `sha256` attribute values and the same `url` should not succeed.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/66798058/8fbb4237-2bed-4500-a4cb-2afd9a616406)

diff from two resulted outputs:
![image](https://github.com/NixOS/nixpkgs/assets/66798058/ad11dd7c-e8ae-475b-ae5a-6d503d217b48)

### Additional context
Sometimes the processing does not get applied, sometimes only some part of processing completes, sometimes it goes through like it should. Absolutely no idea what is happening.

### Notify maintainers

Not sure who really maintains it

@vcunat
@ncfavier
@Artturin

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24, NixOS, 23.05 (Stoat), 23.05.20230419.645bc49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(niki4tap): `"nixos-unstable, nixpkgs-unstable"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249641
