From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apparmor: add some policies and improve abstractions and utils
Date: Thu, 03 Aug 2023 12:06:49 +0000
Message-ID: <242538.rc1283108326@nixpkgs.nixlore.dev>
In-Reply-To: <242538.patch.0f474b4c6cd6@nixpkgs.nixlore.dev>
References: <242538@nixpkgs.nixlore.dev> <242538.patch.0f474b4c6cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242538#discussion_r1283108326
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor/includes.nix b/nixos/modules/security/apparmor/includes.nix
> @@ -62,7 +62,7 @@ config.security.apparmor.includes = {
>      include "${pkgs.apparmor-profiles}/etc/apparmor.d/abstractions/base"
>      r ${pkgs.stdenv.cc.libc}/share/locale/**,
>      r ${pkgs.stdenv.cc.libc}/share/locale.alias,
> -    ${lib.optionalString (pkgs.glibcLocales != null) "r ${pkgs.glibcLocales}/lib/locale/locale-archive,"}
> +    r ${config.i18n.glibcLocales}/lib/locale/locale-archive,

Slightly unrelated, but is there a reason we're using `r $path,` instead of `$path r`?

The second way is what I've seen everywhere else and iirc also what the profiles in `apparmor-profiles` contain.
