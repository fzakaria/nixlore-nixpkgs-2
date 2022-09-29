From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv6 fixes
Date: Thu, 29 Sep 2022 22:01:58 +0000
Message-ID: <193492.rc984055828@nixpkgs.nixlore.dev>
In-Reply-To: <193492.rc983966415@nixpkgs.nixlore.dev>
References: <193492@nixpkgs.nixlore.dev> <193492.rc983966415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193492#discussion_r984055828
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14259,6 +14259,7 @@ with pkgs;
>        /**/ if platform.isDarwin then 11
>        else if platform.isFreeBSD then 7
>        else if platform.isAndroid then 12
> +      else if platform.isAarch32 then 7

Yes it's `armv7l-hf-multiplatform`. The "example" platform names under `pkgsCross` are a proper mess... 

`pkgsCross.armv7l-hf-multiplatform.llvmPackages.compiler-rt-libc` cross-compiles and is already cached.

I'm not exactly sure which property to check to be *the most correct* here.

```
nix-repl> platform.gcc.arch
"armv6"

nix-repl> platform.system  
"armv6l-linux"

nix-repl> platform.uname.processor
"armv6l"

nix-repl> platform.parsed.cpu.arch
"armv6"
```

searching for `armv6` and `==`, I see `stdenv.hostPlatform.system == "armv6l-linux"` is the most often used, so `platform.system == "armv6l-linux"` might be the way to go here.
