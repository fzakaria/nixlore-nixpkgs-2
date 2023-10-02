From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 15:55:44 +0000
Message-ID: <258301.rc1342880036@nixpkgs.nixlore.dev>
In-Reply-To: <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1342880036
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    SDL2
> +    which
> +    yad
> +    zlib
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace vs/sdlnet/ltmain.sh vs/sdlnet/acinclude/libtool.m4 --replace /usr/bin/file ${file}/bin/file

By refactoring the vendored SDL_net into a separate derivation below, our `configurePhase` should already patch this in produced `configure` scripts:
https://github.com/NixOS/nixpkgs/blob/0c7ffbc66e6d78c50c38e717ec91a2a14e0622fb/pkgs/stdenv/generic/setup.sh#L1242-L1253

But despite that, I know that not patching this emits a warning… but I don't remember if that warning actually mattered for anything?
