From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: generalise showPlatforms
Date: Fri, 24 Mar 2023 07:13:01 +0000
Message-ID: <222792.r1356114111@nixpkgs.nixlore.dev>
In-Reply-To: <222792@nixpkgs.nixlore.dev>
References: <222792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222792#pullrequestreview-1356114111
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still wrong.

```
$ NIXPKGS_ALLOW_BROKEN=1 nix-instantiate . -A pkgsStatic.systemd
error: Package ‘systemd-252.5’ in /git/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:724 is only supported on `aarch64-linux armv5tel-linux armv6l-linux armv7a-linux armv7l-linux i686-linux m68k-linux microblaze-linux microblazeel-linux mipsel-linux mips64el-linux powerpc64-linux powerpc64le-linux riscv32-linux riscv64-linux s390-linux s390x-linux x86_64-linux` but not on requested ‘x86_64-linux’, refusing to evaluate.
```
:-1:

(The `NIXPKGS_ALLOW_BROKEN=1` is only because the simplest counterexample, `systemd`, declares itself to be `meta.broken` on the platforms it doesn't support -- which is sort of going overboard).

Note the bolded portions:

error: Package ‘systemd-252.5’ in /git/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:724 **is only supported on** `aarch64-linux armv5tel-linux armv6l-linux armv7a-linux armv7l-linux i686-linux m68k-linux microblaze-linux microblazeel-linux mipsel-linux mips64el-linux powerpc64-linux powerpc64le-linux riscv32-linux riscv64-linux s390-linux s390x-linux `**`x86_64-linux`** but not on requested **`x86_64-linux`**, refusing to evaluate.

The error message is telling the user that this package is only supported on `x86_64-linux`, so it's unsupported on `x86_64-linux`.

### You cannot just `lib.filter lib.systems.all` and expect the result to explain the problem to the user
