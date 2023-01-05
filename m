From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.htop: fix build
Date: Thu, 05 Jan 2023 00:45:43 +0000
Message-ID: <209111.rc1062000613@nixpkgs.nixlore.dev>
In-Reply-To: <209111.patch.ab5a0dbfe94e@nixpkgs.nixlore.dev>
References: <209111@nixpkgs.nixlore.dev> <209111.patch.ab5a0dbfe94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209111#discussion_r1062000613
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -2,7 +2,8 @@
>  , ncurses
>  , IOKit
>  , sensorsSupport ? stdenv.isLinux, lm_sensors
> -, systemdSupport ? stdenv.isLinux, systemd
> +, systemdSupport ? stdenv.isLinux && !stdenv.hostPlatform.isStatic

```suggestion
, systemdSupport ? stdenv.isLinux && lib.meta.availableOn stdenv.hostPlatform systemd
```
or
```suggestion
, systemdSupport ? stdenv.isLinux && stdenv.hostPlatform.libc == "glibc"
```
didn't tested but might need parenthesis.

Your check is clearly false because glibc can be static (see glibc.static)
