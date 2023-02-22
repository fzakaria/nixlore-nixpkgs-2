From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxPackages_6_2.nvidia_x11
Date: Wed, 22 Feb 2023 11:58:22 +0000
Message-ID: <217674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217674
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `linuxPackages_6_2.nvidia_x11`

### Build log

- package is marked as broken

### Additional context

I marked this package as broken starting with linux 6.2 because https://github.com/torvalds/linux/commit/4fd5f70ce14da230c6a29648c3d51a48ee0b4bfd enables `X86_KERNEL_IBT` by default.
The binary blobs included with the nvidia driver are not compiled with support for IBT and nvidia hasn't been able to update their internal toolchain to support it at this point.

Rather than leave it broken, we should probably check if the driver is built using the proprietary blobs and add the `ibt=off` kernel parameter starting with linux 6.2.

### Notify maintainers

@NickCao @superherointj

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217674
