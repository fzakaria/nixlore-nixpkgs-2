From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Shotcut: 21.09.20 -> 23.07.29
Date: Mon, 21 Aug 2023 05:27:02 +0000
Message-ID: <250186.rc1299612806@nixpkgs.nixlore.dev>
In-Reply-To: <250186.patch.4a963eac11cf@nixpkgs.nixlore.dev>
References: <250186@nixpkgs.nixlore.dev> <250186.patch.4a963eac11cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250186#discussion_r1299612806
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -41,16 +40,14 @@ mkDerivation rec {
> [...]
> -  qmakeFlags = [
> -    "QMAKE_LRELEASE=${lib.getDev qttools}/bin/lrelease"
> -    "SHOTCUT_VERSION=${version}"
> +  cmakeFlags = [
> +    "CMAKE_LRELEASE=${lib.getDev qttools}/bin/lrelease"
> +    "-DSHOTCUT_VERSION=${version}"
>      "DEFINES+=SHOTCUT_NOUPGRADE"
>    ];

`qmakeFlags` can't just be turned into `cmakeFlags` by changing the attribute name, the two build managers don't have the same formats & ways of doing things. You'll need to adjust the values accordingly.

- `QMAKE_LRELEASE`: I think you should try dropping this outright instead of this rename, `qttools` in `nativeBuildInputs` should be enough for `lrelease` to be found & used?
- `SHOTCUT_VERSION`: Prepending `-D` as i suggested it to you is enough here, we want to define [a CMake variable](https://github.com/mltframework/shotcut/blob/5fb954d30506f68d7fd83b24779fe635986f1921/CMakeLists.txt#L7-L9) there.
- `DEFINES+=SHOTCUT_NOUPGRADE`: Trickier:
  This is to stop shotcut from running a new version check for users, as that's fairly useless in our case. But upstream doesn't provide any way to conveniently disable this, you're expected to pass through a C `#define`.
  In QMake, you could add the define by passing `DEFINES+=<name>=<val>`. With CMake the least-destructive way is likely to pass it as `-DSHOTCUT_NOUPGRADE` via the [`CXXFLAGS`](https://cmake.org/cmake/help/v3.27/envvar/CXXFLAGS.html) envvar before the first call to CMake (prolly in `preConfigure`?).
  Or, bypassing the need to mess with envvars, you could add `-DSHOTCUT_NOUPGRADE` to `env.NIX_CFLAGS_COMPILE` above to smuggle it into the compilation.
  I don't like any of these options, upstream should really just add a CMake `option` for this…
