From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 0.36.0 -> 0.37.0
Date: Sun, 22 May 2022 07:28:27 +0000
Message-ID: <173870.rc878810082@nixpkgs.nixlore.dev>
In-Reply-To: <173870.patch.dc34b6e90e92@nixpkgs.nixlore.dev>
References: <173870@nixpkgs.nixlore.dev> <173870.patch.dc34b6e90e92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173870#discussion_r878810082
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -1,24 +1,24 @@
> [...]
> +  cargoSha256 = "sha256-X+KDeWavFTBaxbSPlIiyuiBC7wg1/5C/NXp+VEY8Mk8=";
>  
>    # This environment variable is required so that when wasmtime tries
>    # to run tests by using the rusty_v8 crate, it does not try to
>    # download a static v8 build from the Internet, what would break
>    # build hermetism.
> -  RUSTY_V8_ARCHIVE = "${v8}/lib/libv8.a";
> +  RUSTY_V8_ARCHIVE = lib.optionalString stdenv.isLinux "${v8}/lib/libv8.a";

Force pushed to replace `lib.optionals` with `lib.optionalString`.
