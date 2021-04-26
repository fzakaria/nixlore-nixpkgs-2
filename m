From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: init at unstable-2021-04-25
Date: Mon, 26 Apr 2021 09:29:36 +0000
Message-ID: <120618.c826673124@nixpkgs.nixlore.dev>
In-Reply-To: <120618@nixpkgs.nixlore.dev>
References: <120618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120618#issuecomment-826673124
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - 1 suggestion:
>   - warning: [unnecessary-parallel-building](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md)
>     Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

`enableParallelBuilding = true` makes a difference here because CMake's special `cmakeConfigurePhase` is skipped via `dontUseCmakeConfigure = true`. See https://github.com/jtojnar/nixpkgs-hammering/issues/101.
