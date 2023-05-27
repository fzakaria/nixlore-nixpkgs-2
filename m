From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Sat, 27 May 2023 11:03:23 +0000
Message-ID: <234311.rc1207880576@nixpkgs.nixlore.dev>
In-Reply-To: <234311.rc1207446966@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.rc1207446966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1207880576
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1039,6 +1039,13 @@ let
> [...]
>        CHROMEOS_PSTORE = module;
> +    } // optionalAttrs (versionAtLeast version "6.3" && (stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.system == "aarch64-linux")) {
> +      GCC_PLUGINS = no;
> +      RUST = yes;
> +      SAMPLES = yes;
> +      SAMPLES_RUST = yes;
> +      SAMPLE_RUST_MINIMAL = module;
> +      SAMPLE_RUST_PRINT = module;

Have you checked whether this actually builds the samples? I don't see any Rust code being built?
