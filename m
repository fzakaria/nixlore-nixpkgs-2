From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Thu, 22 Jun 2023 15:02:27 +0000
Message-ID: <234311.rc1238665282@nixpkgs.nixlore.dev>
In-Reply-To: <234311.rc1207446966@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.rc1207446966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1238665282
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

@yu-re-ka Did you have a moment to look into this?
