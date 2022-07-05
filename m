From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: enable /proc/uptime support when cross-compiling
Date: Tue, 05 Jul 2022 05:50:25 +0000
Message-ID: <180173.rc913407719@nixpkgs.nixlore.dev>
In-Reply-To: <180173.patch.03d159b493e7@nixpkgs.nixlore.dev>
References: <180173@nixpkgs.nixlore.dev> <180173.patch.03d159b493e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180173#discussion_r913407719
X-GitHub-Login: dasJ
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

We do now have a `isCross` variable in this scope, using that would be cleaner imo
