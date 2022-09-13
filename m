From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ante: init at unstable-2022-08-22
Date: Tue, 13 Sep 2022 19:00:31 +0000
Message-ID: <187607.rc969986594@nixpkgs.nixlore.dev>
In-Reply-To: <187607.rc969911075@nixpkgs.nixlore.dev>
References: <187607@nixpkgs.nixlore.dev> <187607.rc969911075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187607#discussion_r969986594
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ante/default.nix b/pkgs/development/compilers/ante/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "jfecher";
> +    repo = "ante";
> +    rev = "8b708d549c213c34e4ca62d31cf0dd25bfa7b548";
> +    sha256 = "sha256-s8nDuG32lI4pBLsOzgfyUGpc7/r0j4EhzH54ErBK7A0=";
> +  };
> +  cargoSha256 = "sha256-29D7kPG7vop9lIxWQnaHkCTRY8YsCjERRCOvbU7oemQ=";
> +
> +  nativeBuildInputs = [ llvmPackages_13.llvm ];

`llvmPackages` are indeed included with rustc that's part of `rustPlatform`. I could in theory extract them with `rustPlatform.rust.rustc.passthru.llvmPackages`, however llvm-sys requires a [specific minor version of llvm](https://crates.io/crates/llvm-sys#llvm-compatibility), which for ante is 13.0.*, and the version of llvmPackages bundled with rustc is 14.0.1.

I'm generating the system variable pointing to the location of the llvmPackages using the actual version of that package, so I could either set the `LLVM_SYS_#{llvm-sys-ver}_IGNORE_BLOCKLIST` variable to true, rebuild the rust platform with the appropriate version of llvm and then build ante with it, or keep things as they are.

Though with the `LLVM_SYS_${llvm-sys-ver}_PREFIX` variable set, the build seems to succeed without the nativeBuildInputs, so they probably can be removed, but `llvmPackages_13` will probably need to still be used for setting that build variable.
