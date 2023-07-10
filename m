From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: Fix CMake config
Date: Mon, 10 Jul 2023 15:35:30 +0000
Message-ID: <242657.c1629208828@nixpkgs.nixlore.dev>
In-Reply-To: <242657@nixpkgs.nixlore.dev>
References: <242657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242657#issuecomment-1629208828
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `FluidSynthTargets.cmake` is back to using an absolute path of `fluidsynth.out`.
`set(_IMPORT_PREFIX "/nix/store/wz4zq40h5hymr1phfdwg64xliwai7xy0-fluidsynth-2.3.2")`

- `install_name` on Darwin looks good
```
$ otool -L /nix/store/am19r6l5d1p1dx1955sahd9dncwhq9lk-fluidsynth-2.3.2/lib/libfluidsynth.dylib | head -n2
/nix/store/am19r6l5d1p1dx1955sahd9dncwhq9lk-fluidsynth-2.3.2/lib/libfluidsynth.dylib:
        /nix/store/am19r6l5d1p1dx1955sahd9dncwhq9lk-fluidsynth-2.3.2/lib/libfluidsynth.3.dylib (compatibility version 3.0.0, current version 3.2.0)
```

- building `easyrpg-player` with `fluidsynth` works now
