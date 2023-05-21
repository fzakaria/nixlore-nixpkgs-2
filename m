From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Sun, 21 May 2023 09:23:49 +0000
Message-ID: <215158.rc1199729217@nixpkgs.nixlore.dev>
In-Reply-To: <215158.rc1195307805@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.rc1195307805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1199729217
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

I built without these flags on x86 and `-O2` is already set in the environment. Setting `-mtune=` is something that we avoid doing and there have been proposals for doing hardware specific optimizations but no one has come forward with benchmarks or compelling reasons to go through the effort of managing `-mtune` like Gentoo does. ARM and RISC is a different story but CPU specific flags should still be a part of the `stdenv.`
