From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.17.311 -> 0.17.598
Date: Sun, 28 Feb 2021 16:27:30 +0000
Message-ID: <114662.c787478711@nixpkgs.nixlore.dev>
In-Reply-To: <114662@nixpkgs.nixlore.dev>
References: <114662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114662#issuecomment-787478711
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114662` at f35fbf2f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jackett <https://gist.github.com/214a6ef8e1d1a69a53664e90fe21415c>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/jackett/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/jackett/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
