From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fractal: Test timeout on aarch64-linux
Date: Sun, 04 Oct 2020 07:02:12 +0000
Message-ID: <99533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99533
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building fractal fails on aarch64-linux, both a physical device and cross-compilation on my desktop. Compilation will succeed, but the test phase will time out and the build will be considered a failure.

**To Reproduce**
Steps to reproduce the behavior:
- `nix-build '<channel>' -A fractal` on `aarch64-linux` device
- `nix-build '<channel>' -A fractal --argstr system aarch64-linux` on foreign architecture with binfmt emulation for `aarch64-linux` enabled

(Tested channel on my end was nixos-unstable)

Compilation will succeed, but the test phase will time out and the build will be considered a failure.

**Expected behavior**
Installation finishes after successful build.

**Screenshots**
![grafik](https://user-images.githubusercontent.com/23431373/95008758-11f4b480-061d-11eb-83bc-6519acbb0460.png)
![grafik](https://user-images.githubusercontent.com/23431373/95008766-1d47e000-061d-11eb-8d17-da39b6215e13.png)

**Additional context**
\-

**Notify maintainers**
cc @dtzWill @worldofpeace

**Metadata**
(`aarch64-linux` device)
- system: `"aarch64-linux"`
- host os: `Linux 5.8.0, postmarketOS, 1.23.0-905a5ce3`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.7`
- channels(bt1cn): `"nixpkgs-21.03pre234895.72b9660dc18"`
- nixpkgs: `/home/bt1cn/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ fractal ]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99533
