From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: rpath pipewire
Date: Sat, 01 May 2021 23:32:51 +0000
Message-ID: <121445.c830709185@nixpkgs.nixlore.dev>
In-Reply-To: <121445@nixpkgs.nixlore.dev>
References: <121445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121445#issuecomment-830709185
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121445` at 6866364f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- dropbox
- dropbox-cli
- firefox-beta-bin-unwrapped
- mate.caja-dropbox

  2 packages built successfully:

- firefox-bin-unwrapped
- firefox-devedition-bin-unwrapped

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:154:3:
```
    |
154 |   installPhase =
    |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:149:3:
```
    |
149 |   patchPhase = ''
    |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:142:3:
```
    |
142 |   buildInputs = [ wrapGAppsHook gtk3 gnome3.adwaita-icon-theme ];
    |   ^
```
