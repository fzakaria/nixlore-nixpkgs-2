From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Tue, 16 May 2023 15:02:09 +0000
Message-ID: <215158.rc1195307805@nixpkgs.nixlore.dev>
In-Reply-To: <215158.patch.bc764f454643@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.patch.bc764f454643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1195307805
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
> @@ -0,0 +1,187 @@
> [...]
> +  vmsByPlatform = {
> +    "aarch64-linux" = {
> +      "squeak-cog-spur" = buildVM {
> +        platformDir = "linux64ARMv8";
> +        vmName = "squeak.cog.spur";
> +        scriptName = "squeak";
> +        configureFlagsArray = ''(
> +          CFLAGS="-march=armv8-a -mtune=cortex-a72 -g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -DCOGMTVM=0 -DDUAL_MAPPED_CODE_ZONE=1"

Setting flags like `-march=` `-mtune=` or `-O2` shouldn't be done at the derivation. The compiler wrapper and autotools should set those using their own mechanisms. When flags are set like this they are impractical to override.
