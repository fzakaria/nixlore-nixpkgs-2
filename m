From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: conditionalize the nonexistent sysroot hack
Date: Tue, 31 Jan 2023 08:21:21 +0000
Message-ID: <213738.rc1091585373@nixpkgs.nixlore.dev>
In-Reply-To: <213738.rc1091571761@nixpkgs.nixlore.dev>
References: <213738@nixpkgs.nixlore.dev> <213738.rc1091571761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213738#discussion_r1091585373
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -343,10 +344,18 @@ stdenv.mkDerivation {
> [...]
> +    # used. 'cc-cflags-before' is used to allow user's --sysroot= option
> +    # to override our default.
>      + optionalString (libc != null) (''
>        touch "$out/nix-support/libc-cflags"
>        touch "$out/nix-support/libc-ldflags"
>        echo "-B${libc_lib}${libc.libdir or "/lib/"}" >> $out/nix-support/libc-crt1-cflags
> +    '' + optionalString enableNonExistentSysroot ''
> +      echo "--sysroot=/nix/store/does/not/exist" >> $out/nix-support/cc-cflags-before

My suggestion would be to explore ways to add the flag locally to the place where it's intended to be used instead of changing the driver. I still think it's too heavy a hammer even for `gcc`.
