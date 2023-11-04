From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Sat, 04 Nov 2023 23:51:54 +0000
Message-ID: <233628.rc1382482877@nixpkgs.nixlore.dev>
In-Reply-To: <233628.rc1382474004@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev> <233628.rc1382474004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#discussion_r1382482877
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -5,89 +5,6 @@
> [...]
> -  # https://doc.rust-lang.org/reference/conditional-compilation.html#target_os
> -  toTargetOs = platform:
> -    /**/ if platform ? rustc.platform then platform.rustc.platform.os or "none"
> -    else if platform.isDarwin then "macos"
> -    else platform.parsed.kernel.name;
> -
> -  # https://doc.rust-lang.org/reference/conditional-compilation.html#target_family
> -  toTargetFamily = platform:

```
       error: attribute 'arch' missing

       at /git/ubik/nixpkgs/pkgs/build-support/rust/lib/default.nix:70:5:

           69|   # lib.warn "`rust.${old} platform` is deprecated. Use `platform.rust.${new}` instead."
           70|     platform.rust.${new})
             |     ^
           71| {
```
