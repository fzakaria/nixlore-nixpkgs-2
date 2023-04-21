From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] tillitis-{gateware,firmware,qemu}: init at 23.03.1
Date: Fri, 21 Apr 2023 07:29:57 +0000
Message-ID: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `2023-Apr-21`: the emulator [works](https://github.com/NixOS/nixpkgs/pull/227404#issuecomment-1518359567)! :tada:

#### What is this?

[Tillitis](https://www.tillitis.se/) is an ~owner-controlled~ (Edit: apparently [I have been hoodwinked](https://github.com/NixOS/nixpkgs/pull/227404#issuecomment-1524106773)) cryptographic token, created by [Mullvad](https://mullvad.net/en/blog/2022/9/19/mullvad-creates-a-hardware-company/).

<img src=https://user-images.githubusercontent.com/54836058/233571764-c9f157c6-8069-4d82-8489-5d82f04a9a78.jpg width=50%>

#### Description of changes

- [x] All of it builds using our `clang`, `qemu`, `sdcc`, and FPGA circuit synthesis tools (`yosys`/`nextpnr`) instead of the  dockerified toolchain that Tillitis provides.
- [x] The emulator [works](https://github.com/NixOS/nixpkgs/pull/227404#issuecomment-1518359567)
- [ ] Try the gateware on real hardware (mine cleared customs this week, arrived yesterday)

I'm probably abusing `pkgsCross` here.  But I can't get a full `riscv32-none-elf`-targeted `clang` to compile, even after spending a *lot* of time fighting with `llvmPackages.libstdcxx` (needed for a full stdenv bootstrap even though Tillitis doesn't use C++).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] powerpc64le-linux
  - [ ] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227404
base-commit: a3bc6d87d5eb4ab83d642a46423201b41bf0912a
