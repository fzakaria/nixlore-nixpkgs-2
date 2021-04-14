From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.55.0 -> 1.55.2
Date: Wed, 14 Apr 2021 01:19:05 +0000
Message-ID: <119381.c819153091@nixpkgs.nixlore.dev>
In-Reply-To: <119381@nixpkgs.nixlore.dev>
References: <119381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119381#issuecomment-819153091
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119381` at 2dbce914 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- vscode
- vscode-with-extensions

--------

Result of `nixpkgs-review pr 119381` at 2dbce914 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- vscode
- vscode-with-extensions

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/editors/vscode/generic.nix:63:5:
```
   |
63 |     buildInputs = [ libsecret libXScrnSaver libxshmfence ]
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/vscode/generic.nix:73:5:
```
   |
73 |     installPhase =
   |     ^
```
