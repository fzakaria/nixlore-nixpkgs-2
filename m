From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: don't build shared libraries in static build
Date: Sun, 24 Apr 2022 12:58:28 +0000
Message-ID: <170042.rc857122824@nixpkgs.nixlore.dev>
In-Reply-To: <170042.rc857121452@nixpkgs.nixlore.dev>
References: <170042@nixpkgs.nixlore.dev> <170042.rc857121452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170042#discussion_r857122824
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mimalloc/default.nix b/pkgs/development/libraries/mimalloc/default.nix
> @@ -1,6 +1,7 @@
>  { lib, stdenv, fetchFromGitHub, cmake, ninja
>  , fetchpatch
>  , secureBuild ? false
> +, overrideMalloc ? null

I don't think I agree with this change. Note that the upstream default is `overrideMalloc = true / ON`, so changing this to false by default will almost certainly break (or end up falling back to glibc's allocator) whatever is currently depending on mimalloc as it is. This would apply to `rust-analyzer` with `useMimalloc = true`, any packages or development environments that use mimalloc but which are not in nixpkgs, and the system-wide `environment.memoryAllocator.provider` option.

If you prefer this style then I'd be OK with setting it to `true`, rather than `false`, instead of the `null` approach which falls back to whatever the upstream mimalloc does at any point in time.
