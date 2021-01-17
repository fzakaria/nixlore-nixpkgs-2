From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add lua support
Date: Sun, 17 Jan 2021 08:53:24 +0000
Message-ID: <109551.rc559099607@nixpkgs.nixlore.dev>
In-Reply-To: <109551.rc558982668@nixpkgs.nixlore.dev>
References: <109551@nixpkgs.nixlore.dev> <109551.rc558982668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109551#discussion_r559099607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -1,8 +1,9 @@
> -{ stdenv, lib, fetchurl, perl, pkgconfig, systemd, openssl
> +{ stdenv, lib, fetchurl, fetchpatch, perl, pkgconfig, systemd, openssl
>  , bzip2, zlib, lz4, inotify-tools, pam, libcap
>  , clucene_core_2, icu, openldap, libsodium, libstemmer, cyrus_sasl
>  , nixosTests
>  # Auth modules
> +, withLua ? true, lua, autoreconfHook

I don't think that answering a simple question with a thumbs down is how we want to communicate here. If all other distros enable this by default then we can just enable it without any flag. If none of the distros enable it by default then we need to think about it a bit more. If it does not decrease security or increase closure size by that much we can also enable it by default and maybe add a flag to disable it. If it is a feature you definitely want to disable by default then a by default disabled flag is required.

I just think it is a good idea to maybe talk two sentences about such a flag in a program like dovecot which might impact a lot of people before adding a default enabled flag which might or might not cause a big change for all of them. If we can't do that then I don't think I work as a reviewer for your PRs.
