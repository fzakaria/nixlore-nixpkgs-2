From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/rustc-wrapper: Enforce -crt-static and link-self-contained=no on dynamic musl
Date: Mon, 14 Dec 2026 02:15:10 +0000
Message-ID: <591914.rc4907624245@nixpkgs.nixlore.dev>
In-Reply-To: <591914.patch.9f5abd14a921@nixpkgs.nixlore.dev>
References: <591914@nixpkgs.nixlore.dev> <591914.patch.9f5abd14a921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591914#discussion_r4907624245
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
> @@ -25,9 +25,11 @@ let
> [...]
>    # because rustc does not support +crt-static host platforms
>    # anyway.
> -  defaultArgs = lib.optionalString (
> -    with rustc-unwrapped.stdenv.targetPlatform; isMusl && !isStatic
> -  ) "-C target-feature=-crt-static";
> +  defaultArgs = lib.concatStringsSep " " (
> +    with rustc-unwrapped.stdenv.targetPlatform;
> +    lib.optional isMusl "-C link-self-contained=no"

perhaps a silly question, im not certain of all the mechanics around here. does unconditionally passing `-Clink-self-contained=no` make sense if one is using the rustc wrapper outside of nix builds? +crt-static does make sense to me, since it's how the target is defined. but outside of a nix build, is it a guarantee that folks will have the resources that are normally available, like the correct libunwind/libc and whatnot? and if it's not a guarantee, do we care about the use cases that breaks?
