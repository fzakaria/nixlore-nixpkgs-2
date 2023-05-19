From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.doubles: add missing MIPS linux doubles
Date: Fri, 19 May 2023 21:19:10 +0000
Message-ID: <232885.rc1199409649@nixpkgs.nixlore.dev>
In-Reply-To: <232885.patch.0028e60688c7@nixpkgs.nixlore.dev>
References: <232885@nixpkgs.nixlore.dev> <232885.patch.0028e60688c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232885#discussion_r1199409649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
> @@ -34,7 +34,7 @@ with lib.systems.doubles; lib.runTests {
>    testredox = mseteq redox [ "x86_64-redox" ];
>    testgnu = mseteq gnu (linux /* ++ kfreebsd ++ ... */);
>    testillumos = mseteq illumos [ "x86_64-solaris" ];
> -  testlinux = mseteq linux [ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "mips64el-linux" "mipsel-linux" "riscv32-linux" "riscv64-linux" "x86_64-linux" "powerpc64-linux" "powerpc64le-linux" "m68k-linux" "s390-linux" "s390x-linux" "microblaze-linux" "microblazeel-linux" "loongarch64-linux" ];
> +  testlinux = mseteq linux [ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux" "mipsel-linux" "mipsisa32r6-linux" "mipsisa32r6el-linux" "mipsisa64r6-linux" "mipsisa64r6el-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ];

```suggestion
  testlinux = mseteq linux [
    "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux"
    "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux"
    "mips-linux" "mips64-linux" "mips64el-linux" "mipsel-linux" "mipsisa32r6-linux" "mipsisa32r6el-linux" "mipsisa64r6-linux" "mipsisa64r6el-linux"
    "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux"
    "i686-linux" "x86_64-linux"
  ];
```
that line is a bit very long now. Maybe we can weakly group some things together? Feel free to shuffle things around.
