From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Mon, 10 Jul 2023 20:26:05 +0000
Message-ID: <242698.c1629682323@nixpkgs.nixlore.dev>
In-Reply-To: <242698@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#issuecomment-1629682323
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, thanks for helping us with this! Do you think you could also take this opportunity to fix the way we patch the program, by directly using `rpath` instead of `LD_LIBRARY_PATH` as we were discussing [here](https://discourse.nixos.org/t/making-a-development-flake-for-bespoke-synth/29988/8), in order to provide a smoother experience for devs? Should be just a matter of removing:
```
--prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [
          libXrandr
          libXinerama
          libXcursor
          libXScrnSaver
        ]}
```
and adding:
```
NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath (with xorg; [ libX11 libXrandr libXinerama libXext libXcursor libXScrnSaver ])} $NIX_LDFLAGS";
dontPatchELF = true; # needed or nix will try to optimize the binary by removing "useless" rpath
```

Thanks!
