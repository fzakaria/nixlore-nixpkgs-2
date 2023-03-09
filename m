From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 08:10:02 +0000
Message-ID: <209870.rc1130623108@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130623108
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -292,6 +304,79 @@ in
> [...]
> +            # and `--with-build-sysroot=${lib.getDev stdenv.cc.libc}`.
> +            #
> +            configureFlags =
> +              (builtins.filter
> +                (f: !(
> +                  lib.hasPrefix "--with-native-system-header-dir=" f ||
> +                  lib.hasPrefix "--with-build-sysroot=" f
> +                ))

I would say the idiomatic way to override previous instances of the flags is to just pass new values over existing ones:

```
configureFlags = (a.configureFlags or []) ++ [
                "--with-native-system-header-dir=/include"
                "--with-build-sysroot=${lib.getDev final.stdenv.cc.libc}"
];
```
