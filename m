From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixes for mips cross compiling toolchains
Date: Mon, 21 Mar 2022 01:27:09 +0000
Message-ID: <165020.rc830707324@nixpkgs.nixlore.dev>
In-Reply-To: <165020.patch.222c569b76ba@nixpkgs.nixlore.dev>
References: <165020@nixpkgs.nixlore.dev> <165020.patch.222c569b76ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165020#discussion_r830707324
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -28,6 +28,7 @@ let
>      "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux"
>      "armv7l-linux" "i686-linux" "m68k-linux" "mipsel-linux" "mips64el-linux"
>      "powerpc64-linux" "powerpc64le-linux" "riscv32-linux"
> +    "mips-linux" "mips64-linux"

By adding these two tuples to the list in `lib/systems/doubles.nix` you are telling nixpkgs that they evaluate.  However, as you've noticed, they don't evaluate :)  So, you should not probably not add them here until things evaluate.
