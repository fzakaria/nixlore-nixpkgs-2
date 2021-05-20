From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge-beta: init at 91.0.864.27
Date: Thu, 20 May 2021 14:38:56 +0000
Message-ID: <123805.c845180982@nixpkgs.nixlore.dev>
In-Reply-To: <123805@nixpkgs.nixlore.dev>
References: <123805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123805#issuecomment-845180982
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123805` at b59cdb74 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- microsoft-edge-beta

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/networking/browsers/microsoft-edge/default.nix:78:3:
```
   |
78 |   name = "microsoft-edge${suffix}-${version}";
   |   ^
```
Near pkgs/applications/networking/browsers/microsoft-edge/default.nix:76:10:
```
   |
76 |   inherit version;
   |          ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/microsoft-edge/default.nix:102:3:
```
    |
102 |   installPhase = ''
    |   ^
```
