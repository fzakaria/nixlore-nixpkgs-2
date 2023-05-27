From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Sat, 27 May 2023 08:43:07 +0000
Message-ID: <234311.rc1207790681@nixpkgs.nixlore.dev>
In-Reply-To: <234311.rc1207446966@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.rc1207446966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1207790681
X-GitHub-Login: alyssais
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

Considering that they're going to end up in every kernel, I'd rather not.  It won't be long until there are real Rust drivers to test that it works.
