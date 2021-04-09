From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.10.1 -> 0.11.0
Date: Fri, 09 Apr 2021 04:20:28 +0000
Message-ID: <118819.rc610334668@nixpkgs.nixlore.dev>
In-Reply-To: <118819.rc609879752@nixpkgs.nixlore.dev>
References: <118819@nixpkgs.nixlore.dev> <118819.rc609879752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118819#discussion_r610334668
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

The only alternative approach I’ve seen is to make `tremor` a wrapper script that provides `TREMOR_PATH`.

Actually setting an environment variable in the user’s shell is in the domain of NixOS / nix-darwin / home-manager modules.

Out of those options, just patching the default in the code seems to me like the least cludgey / least surprising to users. It’s not unusual for Nix packages to do this, I believe.
