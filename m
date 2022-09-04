From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs static libuv compilation error
Date: Sun, 04 Sep 2022 09:09:05 +0000
Message-ID: <189650.rc962278770@nixpkgs.nixlore.dev>
In-Reply-To: <189650.patch.3d109a257196@nixpkgs.nixlore.dev>
References: <189650@nixpkgs.nixlore.dev> <189650.patch.3d109a257196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189650#discussion_r962278770
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -54,6 +54,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ automake autoconf libtool pkg-config ];
>    buildInputs = lib.optionals stdenv.isDarwin [ ApplicationServices CoreServices ];
> +  patches = [ ./3735-fix-musl-libc-dlerror-test-expectation.patch ];

Since this patch is available on github I would use `fetchpatch` to get it.

Also for every patch applied in nixpkgs we should have commit explaining why it's there and what is required for it to be removed. IT can be something short like:

```
# Fix tests for statically linked variant
# upstream PR is ....
```

2nd line is almost unnecessary if you use fetchpatch.
