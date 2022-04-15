From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Fri, 15 Apr 2022 12:51:22 +0000
Message-ID: <161158.rc851253366@nixpkgs.nixlore.dev>
In-Reply-To: <161158.patch.ff69b8c2bf81@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.patch.ff69b8c2bf81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r851253366
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -482,6 +489,43 @@ rec {
> [...]
> +  gcc_mips64r6_n32 = { gcc = { arch = "mips64r6"; abi = "n32"; }; };
> +  gcc_mips64r2_64  = { gcc = { arch = "mips64r2"; abi =  "64"; }; };
> +  gcc_mips64r6_64  = { gcc = { arch = "mips64r6"; abi =  "64"; }; };
> +
> +  # based on:
> +  #   https://www.mail-archive.com/qemu-discuss@nongnu.org/msg05179.html
> +  #   https://gmplib.org/~tege/qemu.html#mips64-debian
> +  mips64el-qemu-linux-gnuabi64 = (import ./examples).mips64el-linux-gnuabi64 // {

`import ./examples` should be `import ./examples.nix { inherit lib; }`
https://github.com/NixOS/nixpkgs/pull/168784
