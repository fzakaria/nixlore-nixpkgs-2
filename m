From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: enable /proc/uptime support when cross-compiling
Date: Tue, 05 Jul 2022 06:24:58 +0000
Message-ID: <180173.rc913425882@nixpkgs.nixlore.dev>
In-Reply-To: <180173.rc913407719@nixpkgs.nixlore.dev>
References: <180173@nixpkgs.nixlore.dev> <180173.rc913407719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180173#discussion_r913425882
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -118,6 +118,12 @@ stdenv.mkDerivation rec {
>        # TODO(19b98110126fde7cbb1127af7e3fe1568eacad3d): Needed for fstatfs() I
>        # don't know why it is not properly detected cross building with glibc.
>        "fu_cv_sys_stat_statfs2_bsize=yes"
> +    ]
> +    ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform.isLinux) [

I don't think we should be checking whether we're cross-compiing at all.  This isn't a check it makes sense to do at build time in something like Nixpkgs where it's very likely the build machine is not representative of the machines the package will be run on anyway.

So I think it would be better to just set it for all Linux systems, whether cross-compiling or not.  Less cross specific code also means cross is less likely to get accidentally broken in future because it wasn't specifically tested.
