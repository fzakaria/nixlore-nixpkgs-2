From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 16:10:28 +0000
Message-ID: <231127.rc1193008936@nixpkgs.nixlore.dev>
In-Reply-To: <231127.rc1193002008@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.rc1193002008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1193008936
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unixbench/default.nix b/pkgs/development/tools/misc/unixbench/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    libGL
> +  ];
> +
> +  runtimeDependencies = [
> +    coreutils
> +    nettools
> +    glibc
> +    gcc

> Also the script uses glibc executable `locale`. It needs gcc to compile a test c file in runtime, for benchmarking purposes (In this case, specifying one compiler all the time should make more sense). I can change `gcc` to `cc` If it's proper to do that.

`locale` on Darwin is elsewhere; in fact, `glibc` does not even support Darwin. Just use `locale` instead.

https://github.com/NixOS/nixpkgs/blob/9daee206706752c84a40ad207f88d4231a2c9ebd/pkgs/top-level/unixtools.nix#L107-L110

(But this is more bizarre: why not use `pkgs.darwin.adv_cmds` on Darwin instead?)
