From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: warn about use of stdenv.glibc
Date: Wed, 11 May 2022 04:23:48 +0000
Message-ID: <172391.rc869857179@nixpkgs.nixlore.dev>
In-Reply-To: <172391.patch.0c4d65b21efd@nixpkgs.nixlore.dev>
References: <172391@nixpkgs.nixlore.dev> <172391.patch.0c4d65b21efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172391#discussion_r869857179
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
> @@ -54,7 +54,7 @@ buildPythonPackage rec {
>    # twisted.python.runtime.platform.supportsINotify() == False
>    postPatch = lib.optionalString stdenv.isLinux ''
>      substituteInPlace src/twisted/python/_inotify.py --replace \
> -      "ctypes.util.find_library(\"c\")" "'${stdenv.glibc.out}/lib/libc.so.6'"
> +      "ctypes.util.find_library(\"c\")" "'${stdenv.cc.libc}/lib/libc.so.6'"

Also drop the `.6` like with monotonic?
