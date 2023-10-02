From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 15:58:59 +0000
Message-ID: <258301.rc1342883618@nixpkgs.nixlore.dev>
In-Reply-To: <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1342883618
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

```suggestion

    # Use correct pkg-config for cross
    substituteInPlace acinclude.m4 configure.ac \
      --replace 'pkg-config' "$PKG_CONFIG"
  '';
```
