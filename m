From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: 6.4.2 -> 6.5.2, also bump editors, use fetchurl and fix build
Date: Sun, 09 May 2021 13:14:17 +0000
Message-ID: <122340.c835806039@nixpkgs.nixlore.dev>
In-Reply-To: <122340@nixpkgs.nixlore.dev>
References: <122340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122340#issuecomment-835806039
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122340` at 4dd1052a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor

--------

Result of `nixpkgs-review pr 122340` at d191d1b0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/sweethome3d/editors.nix:62:5:
```
   |
62 |     installPhase = ''
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/sweethome3d/editors.nix:77:14:
```
   |
77 |       inherit license;
   |              ^
```
