From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] rust: hooks: fix cross compilation
Date: Sun, 06 Aug 2023 03:28:23 +0000
Message-ID: <247442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247442
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Currently there is some confusion in `pkgs/build-support/rust/hooks/` regarding host vs target; right now there is only "host" defined, but whether it means "host" or "target" seems to fluctuate.

This commit corrects that, ensuring that all variables come in all three flavors (build, host, target) and are used consistently with the nixpkgs convention.

This also fixes the cross-compilation of packages which use `maturinBuildHook` -- hooks go in `nativeBuildInputs` and are phase-shifted backwards by one platform, so to them the `hostPlatform` looks like it is the `targetPlatform`.

Closes #247441
Closes https://github.com/NixOS/nixpkgs/pull/251539

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux (cross from x86_64-linux)
  - [x] powerpc64le-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247442
base-commit: 824eeeec7be5f8dcbb255a6cb369f898b6ea8137
