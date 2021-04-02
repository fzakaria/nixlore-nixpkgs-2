From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add possibility to add command Line arguments
Date: Fri, 02 Apr 2021 20:44:29 +0000
Message-ID: <118360.c812704309@nixpkgs.nixlore.dev>
In-Reply-To: <118360@nixpkgs.nixlore.dev>
References: <118360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118360#issuecomment-812704309
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118360` at 94fbe7cc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- vscode
- vscode-with-extensions
- vscodium

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/editors/vscode/generic.nix:64:5:
```
   |
64 |     buildInputs = [ libsecret libXScrnSaver libxshmfence ]
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/vscode/generic.nix:74:5:
```
   |
74 |     installPhase =
   |     ^
```
--------

Result of `nixpkgs-review pr 118360` at 94fbe7cc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- vscode
- vscode-with-extensions
- vscodium
