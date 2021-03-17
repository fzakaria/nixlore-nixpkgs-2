From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surge: 1.7.1 -> 1.8.1
Date: Wed, 17 Mar 2021 11:00:44 +0000
Message-ID: <116606.c800991034@nixpkgs.nixlore.dev>
In-Reply-To: <116606@nixpkgs.nixlore.dev>
References: <116606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116606#issuecomment-800991034
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116606` at d9eefb9d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- surge <https://gist.github.com/ac955d5d625b4dd5ea0975f366e5426a>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/surge/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/surge/default.nix:45:5:
```
   |
45 |     license = licenses.gpl3;
   |     ^
```
