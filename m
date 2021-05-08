From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.51.0 -> 1.52.0
Date: Sat, 08 May 2021 18:56:30 +0000
Message-ID: <122110.rc628784094@nixpkgs.nixlore.dev>
In-Reply-To: <122110.rc628713387@nixpkgs.nixlore.dev>
References: <122110@nixpkgs.nixlore.dev> <122110.rc628713387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122110#discussion_r628784094
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -117,7 +118,9 @@ stdenv.mkDerivation ((removeAttrs args ["depsExtraArgs"]) // lib.optionalAttrs u
>      rustc
>    ];
>  
> -  buildInputs = buildInputs ++ lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
> +  buildInputs = buildInputs
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]

I think I have found the culprit. The `libc` crate used to unconditionally link `libiconv` on Apple platforms:

```
    if target.contains("-apple-") {
        println!("cargo:rustc-link-lib=iconv");
    }
```

`libc` is a transitive dependency of *many* widely-used crates, such as `rand`, `memchr`,  and `chrono`, so it percolates through much of the Nix ecosystem.

*However*, this dependency is now made conditional in `libc` (only needed when `libiconv` symbols are used):

https://github.com/rust-lang/libc/pull/2150

So, I propose that we revert adding libiconv as a buildinput, since it will become unnecessary as more and more crates adopt the next version of `libc`.
