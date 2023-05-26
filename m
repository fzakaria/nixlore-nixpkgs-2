From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Fri, 26 May 2023 22:46:35 +0000
Message-ID: <234311.rc1207447771@nixpkgs.nixlore.dev>
In-Reply-To: <234311.patch.439b801c272f@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.patch.439b801c272f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1207447771
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -126,7 +130,13 @@ let
> [...]
> -      ++ lib.optional (lib.versionAtLeast version "5.2") pahole;
> +      ++ lib.optional (lib.versionAtLeast version "5.2") pahole
> +      ++ lib.optionals (lib.versionAtLeast version "6.3") [ rust-bindgen rustfmt rustc ]
> +    ;
> +
> +    env = lib.optionalAttrs (lib.versionAtLeast version "6.3") {
> +      RUST_LIB_SRC = rustPlatform.rustLibSrc;
> +    };

I don't feel too strongly, but isn't it confusing to have some environment variables passed through `env`, and others passed through in the root derivation attrset?
