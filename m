From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Wed, 21 Dec 2022 17:22:03 +0000
Message-ID: <207061.rc1054641924@nixpkgs.nixlore.dev>
In-Reply-To: <207061.patch.ee79e4bc7d62@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev> <207061.patch.ee79e4bc7d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#discussion_r1054641924
X-GitHub-Login: fzakaria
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

why not just use patchelf to list the dependencies rather than this bash ?
(does patchelf list the needed transitive? if not, you can write a tiny C binary using https://github.com/lief-project/LIEF)

Might be more maintainable.
