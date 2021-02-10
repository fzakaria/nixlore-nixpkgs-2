From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.dracula: unstable-2020-12-28 -> unstable-2021-02-09
Date: Wed, 10 Feb 2021 02:39:35 +0000
Message-ID: <112608.c776397565@nixpkgs.nixlore.dev>
In-Reply-To: <112608@nixpkgs.nixlore.dev>
References: <112608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112608#issuecomment-776397565
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112608` at 1164fb4a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tmuxPlugins.dracula <https://gist.github.com/27696dbd63437a6f4259041071b6d0f5>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/tmux-plugins/default.nix:34:14:
```
   |
34 |       inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/tmux-plugins/default.nix:34:14:
```
   |
34 |       inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
