From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apparmor: add some policies and improve abstractions and utils
Date: Sun, 12 Nov 2023 23:51:50 +0000
Message-ID: <242538.rc1390511072@nixpkgs.nixlore.dev>
In-Reply-To: <242538.rc1283108326@nixpkgs.nixlore.dev>
References: <242538@nixpkgs.nixlore.dev> <242538.rc1283108326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242538#discussion_r1390511072
X-GitHub-Login: ju1m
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

@ajs124, @tnias, I used that syntax because it was easier for me to read (the permissions part being easier to find/review without keeping them verticaly aligned on the right like suggested on [the documentation examples](https://gitlab.com/apparmor/apparmor/-/wikis/QuickProfileLanguage#rule-modifiers), which would artificially increase diff sizes and thus potential conflicts). This said, I do agree with you that it may cause confusion for others and thus should be changed to the conventional syntax, or the [third syntax](https://gitlab.com/apparmor/apparmor/-/wikis/QuickProfileLanguage#file-rules), which is less terse but mixes the best of the other two:
```
    /path/to/file3       # file rule split over multiple lines
         rw,
```
