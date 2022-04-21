From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit: enable build on aarch64-linux for versions 11.0+
Date: Thu, 21 Apr 2022 17:46:37 +0000
Message-ID: <158350.c1105516630@nixpkgs.nixlore.dev>
In-Reply-To: <158350@nixpkgs.nixlore.dev>
References: <158350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158350#issuecomment-1105516630
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested these changes in the following way:

If I run

```
NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:prusnak/nixpkgs/cuda-aarch64#legacyPackages.aarch64-linux.cudatoolkit_11_6
```

I get

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
Creating directory pkg
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
renamed '/nix/store/a6xivd1blbm9bi1skblrzsa1b5g3hr1m-cudatoolkit-11.6.0/lib64/libcudart.so' -> '/nix/store/bna6nh45plmdnq75alnnw2hnixmac7wx-cudatoolkit-11.6.0-lib/lib/libcudart.so'
renamed '/nix/store/a6xivd1blbm9bi1skblrzsa1b5g3hr1m-cudatoolkit-11.6.0/lib64/libcudart.so.11.0' -> '/nix/store/bna6nh45plmdnq75alnnw2hnixmac7wx-cudatoolkit-11.6.0-lib/lib/libcudart.so.11.0'
renamed '/nix/store/a6xivd1blbm9bi1skblrzsa1b5g3hr1m-cudatoolkit-11.6.0/lib64/libcudart.so.11.6.55' -> '/nix/store/bna6nh45plmdnq75alnnw2hnixmac7wx-cudatoolkit-11.6.0-lib/lib/libcudart.so.11.6.55'
renamed '/nix/store/a6xivd1blbm9bi1skblrzsa1b5g3hr1m-cudatoolkit-11.6.0/lib64/libcudart_static.a' -> '/nix/store/bna6nh45plmdnq75alnnw2hnixmac7wx-cudatoolkit-11.6.0-lib/lib/libcudart_static.a'

Builder called die: Cannot wrap '/nix/store/a6xivd1blbm9bi1skblrzsa1b5g3hr1m-cudatoolkit-11.6.0/bin/nvprof' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/1fdqj6rspaish57gmvwfxqkxzb5ljb24-hook/nix-support/setup-hook
145 wrapProgram /nix/store/1fdqj6rspaish57gmvwfxqkxzb5ljb24-hook/nix-support/setup-hook
1417 genericBuild /nix/store/x2iwjwrj213xdj9qfn5f43ds684h4i20-stdenv-linux/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
```

I tested this on a  on an x86_64 NIxOS host where the system configuration includes
```
boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
```
 to allow the build host to emulate the target environment. I get the same error building natively on an Nvidia Jetson Nano (aaarch64 with Ubuntu).

This is also not just about cudatoolkit_11_6, since cudatoolkit_11_4 fails to build as well. It is an aarch64-specific issue, since building cudatoolkit_11_6 for x86_64 succeeds.

I also think that this PR should stick to just adding `aarch64-linux`. cudatoolkit 11.6 has already landed via another PR. I have not looked at how this is impacted by https://github.com/NixOS/nixpkgs/pull/167016.
