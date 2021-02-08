From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry, mindustry-server: 123.1 -> 124.1
Date: Mon, 08 Feb 2021 13:15:35 +0000
Message-ID: <112392.c775142537@nixpkgs.nixlore.dev>
In-Reply-To: <112392@nixpkgs.nixlore.dev>
References: <112392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112392#issuecomment-775142537
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112392` at 18cb1f9b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mindustry <https://gist.github.com/1c1abd0c338eba57aaec1cd9ca7e3d1a>
- mindustry-wayland <https://gist.github.com/0467169a8fa26693e348d28b7fabeb8c>

  1 package built:

- mindustry-server <https://gist.github.com/72d84f52d3b7aeabcbbf96d40015c3ea>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/games/mindustry/default.nix:149:3:
```
    |
149 |   buildPhase = with lib; ''
    |   ^
```
