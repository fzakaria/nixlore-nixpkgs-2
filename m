From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Breaking glibc changes cause crashes due to impurities
Date: Wed, 19 Aug 2020 16:19:40 +0000
Message-ID: <95808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95808
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is a meta issue to track this problem (I'm not aware of an existing issue). I'm not sure if we can do much here but it seems like the `glibc` library is often loaded from another location that the hard-coded Nix store path (I haven't looked into the why and how).

## Potential causes

- `/run/opengl-driver/`
- Building dependencies with different compilers?
- `$LD_PRELOAD`

### Related issues

- https://github.com/NixOS/nixpkgs/issues/94315 (Various Mesa drivers require newer `glibc`)
- https://github.com/NixOS/nixpkgs/issues/95425 (`haskell-language-server`)
- https://github.com/NixOS/nixpkgs/issues/95769 (`/run/opengl-driver/lib/dri/iHD_drv_video.so` requires newer `glibc`)
- https://github.com/NixOS/nixpkgs/issues/95806 (Mesa driver `iris` requires newer `libstdc++`)
- https://github.com/NixOS/nixpkgs/issues/216361 (TODO)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95808
