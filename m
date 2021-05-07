From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mattermost-desktop: 4.5.2 -> 4.6.2
Date: Fri, 07 May 2021 12:48:09 +0000
Message-ID: <122006.c834348472@nixpkgs.nixlore.dev>
In-Reply-To: <122006@nixpkgs.nixlore.dev>
References: <122006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122006#issuecomment-834348472
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122006` at 083e1d69 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mattermost-desktop

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix:66:5:
```
   |
66 |     buildInputs = [ wrapGAppsHook gtk3 hicolor-icon-theme ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix:68:5:
```
   |
68 |     installPhase = ''
   |     ^
```
