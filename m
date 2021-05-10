From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuchess: 6.2.7 -> 6.2.8
Date: Mon, 10 May 2021 08:52:04 +0000
Message-ID: <122427.c836403273@nixpkgs.nixlore.dev>
In-Reply-To: <122427@nixpkgs.nixlore.dev>
References: <122427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122427#issuecomment-836403273
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122427` at e612d0e0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gnuchess
- xboard

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/games/gnuchess/default.nix:16:14:
```
   |
16 |   inherit (s) name version;
   |              ^
```
Near pkgs/games/gnuchess/default.nix:16:14:
```
   |
16 |   inherit (s) name version;
   |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/games/gnuchess/default.nix:20:10:
```
   |
20 |   inherit buildInputs;
   |          ^
```
--------

Result of `nixpkgs-review pr 122427` at e612d0e0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gnuchess
- xboard
