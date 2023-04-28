From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl: tighten platforms
Date: Fri, 28 Apr 2023 10:16:25 +0000
Message-ID: <228712.rc1180221783@nixpkgs.nixlore.dev>
In-Reply-To: <228712.rc1180220501@nixpkgs.nixlore.dev>
References: <228712@nixpkgs.nixlore.dev> <228712.rc1180220501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228712#discussion_r1180221783
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -149,7 +149,13 @@ stdenv.mkDerivation rec {
> [...]
>      license     = licenses.mit;
> -    platforms   = platforms.linux;
> +    platforms   = [
> +      "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux"
> +      "armv7l-linux" "i686-linux" "x86_64-linux" "m68k-linux"
> +      "microblaze-linux" "microblazeel-linux" "mipsel-linux"
> +      "mips64el-linux" "powerpc64-linux" "powerpc64le-linux"
> +      "riscv64-linux" "s390x-linux"

http://git.musl-libc.org/cgit/musl/tree/arch/riscv64?h=v1.2.3, and I was able to cross-build it okay.
