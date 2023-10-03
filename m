From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Tue, 03 Oct 2023 15:13:15 +0000
Message-ID: <258301.rc1344283094@nixpkgs.nixlore.dev>
In-Reply-To: <258301.rc1342883618@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.rc1342883618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1344283094
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    yad
> +    zlib
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace vs/sdlnet/ltmain.sh vs/sdlnet/acinclude/libtool.m4 --replace /usr/bin/file ${file}/bin/file
> +    patchShebangs .
> +  '';

Nope, this is still necessary for cross. Try `nix-build -A dosbox-x --argstr crossSystem aarch64-linux`:
```
checking for sdl-config... no
checking for SDL - version >= 1.2.0... no
*** The sdl-config script installed by SDL could not be found
*** If SDL was installed in PREFIX, make sure PREFIX/bin is in
*** your path, or set the SDL_CONFIG environment variable to the
*** full path to sdl-config.
configure: error: *** SDL version 1.2.0 not found!
```

This is because the script uses `pkg-config` to query the compiler flags for dependencies, while the correct name of the binary for cross-compiling is `${stdenv.cc.targetPrefix}pkg-config` (stored in shell `$PKG_CONFIG` variable for convenience).
