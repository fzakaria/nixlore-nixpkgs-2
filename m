From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-tumblr-gdpr: 2.1 -> 2.2
Date: Wed, 10 Mar 2021 03:11:58 +0000
Message-ID: <115675.c794795538@nixpkgs.nixlore.dev>
In-Reply-To: <115675@nixpkgs.nixlore.dev>
References: <115675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115675#issuecomment-794795538
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115675` at 0de681ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tt-rss-plugin-tumblr-gdpr <https://gist.github.com/cacbb28877a8242a1a2f306ea52e733e>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/tt-rss/plugin-tumblr-gdpr/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/tt-rss/plugin-tumblr-gdpr/default.nix:27:5:
```
   |
27 |     license = licenses.gpl3;
   |     ^
```
