From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbctl: supported platforms are unix derivatives at the moment
Date: Mon, 07 Nov 2022 01:35:39 +0000
Message-ID: <199920.rc1014937947@nixpkgs.nixlore.dev>
In-Reply-To: <199920.patch.bb3d289ee6d5@nixpkgs.nixlore.dev>
References: <199920@nixpkgs.nixlore.dev> <199920.patch.bb3d289ee6d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199920#discussion_r1014937947
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbctl/default.nix b/pkgs/tools/security/sbctl/default.nix
> @@ -41,5 +41,8 @@ buildGoModule rec {
>      homepage = "https://github.com/Foxboron/sbctl";
>      license = licenses.mit;
>      maintainers = with maintainers; [ raitobezarius ];
> +    # go-uefi do not support darwin at the moment:
> +    # see upstream on https://github.com/Foxboron/go-uefi/issues/13
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.linux;
```

unix would include darwin, not exclude it.

```
nix-repl> lib.platforms.unix
[ "i686-cygwin" "x86_64-cygwin" "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" "i686-freebsd" "x86_64-freebsd" "x86_64-solaris" "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "m68k-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" "i686-openbsd" "x86_64-openbsd" "x86_64-redox" ]

nix-repl> lib.platforms.linux
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ]
