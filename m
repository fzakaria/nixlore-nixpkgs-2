From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Wed, 21 Dec 2022 17:35:06 +0000
Message-ID: <207061.rc1054653651@nixpkgs.nixlore.dev>
In-Reply-To: <207061.rc1054641924@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev> <207061.rc1054641924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#discussion_r1054653651
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/generate-ld-cache.sh b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
> @@ -0,0 +1,42 @@
> +# shellcheck shell=bash
> +
> +fixupOutputHooks+=('if [ -z "${dontGenerateLDCache-}" ]; then generateLDCache "$prefix"; fi')
> +
> +generateLDCache() {

we've done some investigating and it looks like a purpose-built tool that crawls a dep tree and generates a cache file will be the best thing to do. `ld` and `ldconfig` apparently can't be made to work in cross-builds (`ldd` certainly not, for `ldconfig` we've found nothing doing it with glibc. only one instance with uclibc, which doesn't want to build for armv7 right now (and that doesn't bode well for using its ldconfig))

would very much like to make this rust though, C ought to disappear and rustc is in our closures anyways
