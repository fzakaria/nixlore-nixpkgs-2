From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Mon, 26 Jun 2023 00:05:54 +0000
Message-ID: <234311.rc1241337583@nixpkgs.nixlore.dev>
In-Reply-To: <234311.rc1241297860@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.rc1241297860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1241337583
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -126,7 +132,11 @@ let
>      depsBuildBuild = [ buildPackages.stdenv.cc ];
>      nativeBuildInputs = [ perl gmp libmpc mpfr ]
>        ++ lib.optionals (lib.versionAtLeast version "4.16") [ bison flex ]
> -      ++ lib.optional (lib.versionAtLeast version "5.2") pahole;
> +      ++ lib.optional (lib.versionAtLeast version "5.2") pahole
> +      ++ lib.optionals withRust [ rust-bindgen rustfmt rustc ]

Also, when I'm building my asahi kernel for aarch64-linux, I want to have the option to enable the rust dependency even though it is not x86_64 (what is supported by upstream for now), since the asahi kernel contains patches to enable rust support for aarch64.
