From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] coreboot-toolchain: if gnat11.meta.broken then omit ada
Date: Fri, 20 May 2022 22:01:00 +0000
Message-ID: <173808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173808
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #172160

###### Description of changes

Gnat requires a long and increasingly-fragile bootstrapping chain; it has [been broken in past releases](https://github.com/NixOS/nixpkgs/commit/6ac7b19c978e951c124c5ea434c94f95f593888e) and recently [broke just six days before the end of ZHF 22.05](https://github.com/NixOS/nixpkgs/issues/172160#issuecomment-1128719763), and remains broken, which **puts coreboot-tools at risk of being [marked broken](https://github.com/NixOS/nixpkgs/pull/173671) in the 22.05 release**.  The [only proposed fix for gnat](https://github.com/NixOS/nixpkgs/issues/172160#issuecomment-1133012282) requires a patch to `glibc`, which would cause a global rebuild; the ZHF managers are unlikely to agree to something like that with 10 days left until release.

To guard against `coreboot-tools` being marked broken in 22.05 and future releases, let's fall back to omitting ada support (and therefore libgfxinit) rather than failing completely.

Tested with gnat11 marked broken.

On systems that do not pull from cachix, PR #171223 is also required in order to fully unbreak coreboot-toolchain.  Please consider merging that PR as well.  It isn't possible to build `coreboot-toolchain` without that; the only reason we aren't getting failures is because of cached artifacts.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173808
base-commit: 98bcd08cb1778d103bac1149621b3568014aadbd
