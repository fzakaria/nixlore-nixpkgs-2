From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.htop: fix build
Date: Thu, 05 Jan 2023 01:03:11 +0000
Message-ID: <209111.rc1062008133@nixpkgs.nixlore.dev>
In-Reply-To: <209111.rc1062000613@nixpkgs.nixlore.dev>
References: <209111@nixpkgs.nixlore.dev> <209111.rc1062000613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209111#discussion_r1062008133
X-GitHub-Login: KAction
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

It is not about libc, it is about static linking. Systemd builds on dynamic musl, but does not build statically at all, glibc or no glibc. See https://github.com/systemd/systemd/issues/20600#issuecomment-912338965
