From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Sun, 26 Feb 2023 17:30:38 +0000
Message-ID: <211341.rc1118123449@nixpkgs.nixlore.dev>
In-Reply-To: <211341.patch.57221929c932@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.patch.57221929c932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1118123449
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    curl
> +    gtk3
> +    webkitgtk
> +  ];
> +
> +  # To add the libraries to the rpath, needed or the program segfaults
> +  NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath buildInputs}";
> +  dontPatchELF = true;

I'm not sure if turning off patchelf has any significant side-effects. I generally see packages solve this by adding a `wrapProgram` (from `makeWrapper` setup hook) in `installPhase` or `postInstall` to prefix `LD_LIBRARY_PATH`, but I've no strong opinions since I do see this construction elsewhere in nixpkgs too

The `libGL` and `libX*` deps could be moved to such a call (since they aren't needed at build-time) if you ended up preferring that:

```
    wrapProgram $out/bin/sonobus \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL libX11 libXcursor libXext libXinerama libXrandr ]}"
```
