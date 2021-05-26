From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Wed, 26 May 2021 15:18:47 +0000
Message-ID: <124506.c848859654@nixpkgs.nixlore.dev>
In-Reply-To: <124506@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#issuecomment-848859654
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124506` at 51173f32 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nixos-install-tools

  1 package built successfully:

- frr

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124506` at 51173f32 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nixos-install-tools

  1 package built successfully:

- frr

  5 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/frr/default.nix:34:3:
```
   |
34 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/frr/default.nix:34:3:
```
   |
34 |   buildInputs =
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/frr/default.nix:87:5:
```
   |
87 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/frr/default.nix:85:5:
```
   |
85 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `less`.
Near pkgs/servers/frr/default.nix:9:3:
```
  |
9 | , less
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
