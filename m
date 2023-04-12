From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Wed, 12 Apr 2023 08:17:31 +0000
Message-ID: <194475.rc1163787203@nixpkgs.nixlore.dev>
In-Reply-To: <194475.rc1163692308@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.rc1163692308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1163787203
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -132,34 +129,36 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
> [...]
>      # default to Rust's platforms
>      platforms = rustc.meta.platforms;
> -  } // meta;
> -})
> +  } // (previousAttrs.meta or {});
> +};
> +
> +in args: (stdenv.mkDerivation args).overrideAttrs rustOverride

Yeah, accidentally running into infinite recursions also happened to me a few times :smile:
