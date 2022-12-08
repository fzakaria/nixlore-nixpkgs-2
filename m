From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: add support for ARM feature flags
Date: Thu, 08 Dec 2022 02:33:32 +0000
Message-ID: <205086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205086
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

On Aarch64, GCC and Clang both accept a suffix consisting of zero or more "feature flags" to the values of `-march` and `-mcpu`:

  https://gcc.gnu.org/onlinedocs/gcc-12.2.0/gcc/AArch64-Options.html#g_t-march-and--mcpu-Feature-Modifiers

Let's provide a way for users to enable these feature modifiers in `{local,cross}System.gcc`.

CC: @alyssais @Ericson2314

###### Things done

- Built on platform(s)
  - [x] x86_64-linux (no eval change)
  - [ ] aarch64-linux (in progress  with `gcc.featureModifiers=["crc" "crypto"]`)
  - [x] powerpc64le-linux (no eval change)
  - [X] mips64el-linux (no eval change)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205086
base-commit: c4d68c8bc24757422e8d7ecfecd287e90280f0fb
