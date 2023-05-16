From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Tue, 16 May 2023 14:02:28 +0000
Message-ID: <215158.rc1195217931@nixpkgs.nixlore.dev>
In-Reply-To: <215158.rc1192167485@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.rc1192167485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1195217931
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
> @@ -0,0 +1,199 @@
> [...]
> +  "squeak.cog.spur" = buildVM {
> +    platformDir = "linux64x64";
> +    vmName = "squeak.cog.spur";
> +    scriptName = "squeak";
> +    configureFlagsArray = ''(
> +        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2 -DCOGMTVM=0"
> +        TARGET_ARCH="-m64"
> +      )'';

Which part looks odd? The values here come from [this file](https://github.com/OpenSmalltalk/opensmalltalk-vm/blob/202206021410/building/linux64x64/squeak.cog.spur/build/mvm#L6-L8)
```sh
OPT="-g -O2 -DNDEBUG -DDEBUGVM=0"
CFLAGS="$OPT -msse2 -DCOGMTVM=0"
```
I'm using [`configureFlagsArray`](https://nixos.org/manual/nixpkgs/stable/#ssec-configure-phase) here because the values  contain spaces.
