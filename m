From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov: init at 0.13.0
Date: Wed, 04 Jan 2023 15:28:41 +0000
Message-ID: <209034.rc1061602853@nixpkgs.nixlore.dev>
In-Reply-To: <209034.rc1061598414@nixpkgs.nixlore.dev>
References: <209034@nixpkgs.nixlore.dev> <209034.rc1061598414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209034#discussion_r1061602853
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ov/default.nix b/pkgs/tools/text/ov/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "tail"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Feature-rich terminal-based text viewer";
> +    homepage = "https://noborus.github.io/ov";
> +    license = licenses.mit;
> +    platforms = platforms.linux ++ platforms.darwin;

```
nix-repl> lib.platforms.unix
[ "i686-cygwin" "x86_64-cygwin" "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" "i686-freebsd" "x86_64-freebsd" "x86_64-solaris" "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "m68k-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" "i686-openbsd" "x86_64-openbsd" "x86_64-redox" ]
```

Looks like it adds cygwin, *BSD, and solaris. I think go has some issues in a cygwin environment.
