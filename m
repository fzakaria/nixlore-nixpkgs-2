From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: fix cross-compilation
Date: Thu, 28 Jul 2022 23:52:38 +0000
Message-ID: <182175.rc932761117@nixpkgs.nixlore.dev>
In-Reply-To: <182175.rc925286961@nixpkgs.nixlore.dev>
References: <182175@nixpkgs.nixlore.dev> <182175.rc925286961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182175#discussion_r932761117
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpsd/default.nix b/pkgs/servers/gpsd/default.nix
> @@ -81,6 +81,7 @@ stdenv.mkDerivation rec {
>      patchShebangs .
>      sed -e "s|systemd_dir = .*|systemd_dir = '$out/lib/systemd/system'|" -i SConscript
>      export TAR=noop
> +    substituteInPlace SConscript --replace "env['CCVERSION']" "env['CC']"

All [`fixCmakeFiles()`](https://github.com/NixOS/nixpkgs/blob/57b2048cc8c34f9a2e3a2edc196e9a98efc3862f/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L6) does is eliminate FHS-assuming absolute paths (`/usr/..`, etc).

It's basically the cmake version of `patchShebangs`.
