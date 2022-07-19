From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust/lib: make arch and os functions respect target JSON
Date: Tue, 19 Jul 2022 22:31:27 +0000
Message-ID: <182031.rc925007380@nixpkgs.nixlore.dev>
In-Reply-To: <182031.patch.39811b1da9fb@nixpkgs.nixlore.dev>
References: <182031@nixpkgs.nixlore.dev> <182031.patch.39811b1da9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182031#discussion_r925007380
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -3,12 +3,14 @@
>  rec {
>    # https://doc.rust-lang.org/reference/conditional-compilation.html#target_arch
>    toTargetArch = platform:
> -    if platform.isAarch32 then "arm"
> +    /**/ if platform ? rustc.platform then platform.rustc.platform.arch

`platform.rustc.platform` would be a rust-specific description of the platform, the target json converted to a Nix value, which must contain an `arch` field.
