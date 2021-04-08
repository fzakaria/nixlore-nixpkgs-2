From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.10.1 -> 0.11.0
Date: Thu, 08 Apr 2021 20:34:55 +0000
Message-ID: <118819.rc610080711@nixpkgs.nixlore.dev>
In-Reply-To: <118819.rc609879752@nixpkgs.nixlore.dev>
References: <118819@nixpkgs.nixlore.dev> <118819.rc609879752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118819#discussion_r610080711
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
> @@ -27,8 +27,8 @@ rustPlatform.buildRustPackage rec {
>  
>    LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
>  
> -  # OPENSSL_NO_VENDOR - If set, always find OpenSSL in the system, even if the vendored feature is enabled.
> -  OPENSSL_NO_VENDOR = 1;
> +  # OPENSSL_STATIC - If set, the crate will statically link to OpenSSL rather than dynamically link.
> +  OPENSSL_STATIC = 1;

It looks like those files are not currently installed anywhere. You probably want to extend `postInstall` to place those in `$out/lib/tremor/tremor-script/lib`.

On top of that, I think what we want is to change this default `TREMOR_PATH` to point to the final `/nix/store` path (`$out`)  instead of `/usr/lib`: https://github.com/tremor-rs/tremor-runtime/blob/24bb6a05b4c303c3d6bbb743a3f6d58c0e73a5fa/tremor-script/src/path.rs#L59

My first thought would be to add a `postPatch` that does this using `sed` (a regular patch won't work, because `$out` is dynamic), but I'm not sure if that's the best / correct way. Also not sure who can advise here. 🤔
