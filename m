From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xoscope: 2.0 -> 2.3
Date: Fri, 27 Aug 2021 13:22:19 +0000
Message-ID: <135906.c907199350@nixpkgs.nixlore.dev>
In-Reply-To: <135906@nixpkgs.nixlore.dev>
References: <135906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135906#issuecomment-907199350
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135906` at 27dcb4bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gtkdatabox
- xoscope

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gtkdatabox/default.nix:26:5:
```
   |
26 |     license = lib.licenses.lgpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 135906` at ee995cb4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gtkdatabox
- xoscope

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

gnum4 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/electronics/xoscope/default.nix:23:3:
```
   |
23 |   buildInputs = [ gtk3 gtkdatabox fftw gnum4 comedilib alsa-lib ];
   |   ^
```
