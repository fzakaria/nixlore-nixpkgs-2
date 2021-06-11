From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tini: don't depend on glibc
Date: Fri, 11 Jun 2021 04:54:10 +0000
Message-ID: <126560.c859263524@nixpkgs.nixlore.dev>
In-Reply-To: <126560@nixpkgs.nixlore.dev>
References: <126560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126560#issuecomment-859263524
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126560` at a20f3c1d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- charliecloud <https://gist.github.com/1e0174b99bb53736acc9e57f60f9e497>
- docker <https://gist.github.com/5dbf7223cbd754e6868dce38691330a3> (docker-edge ,docker_20_10)
- docker-gc <https://gist.github.com/6e5ffc08534064173496577e339db599>
- fn-cli <https://gist.github.com/76f4c4485838b9b8ba7da914f8470f5c>
- grype <https://gist.github.com/7827422f98c095d13bb7d69c3eeca4d6>
- out-of-tree <https://gist.github.com/4f2c7aeef2b6339c9de1709ce4772675>
- pipework <https://gist.github.com/d52bf74a5d5435bf1208c17f107f974d>
- python38Packages.jupyter-repo2docker <https://gist.github.com/65f4407f21743eaa25394c26eae86ccf>
- python39Packages.jupyter-repo2docker <https://gist.github.com/fa9db4f6530149d7b9c4a25b9132d816>

  1 package built successfully:

- tini

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/virtualization/tini/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/virtualization/tini/default.nix:14:3:
```
   |
14 |   patchPhase = "sed -i /tini-static/d CMakeLists.txt";
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126560` at a20f3c1d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- charliecloud <https://gist.github.com/3252c99b62812d1b45d477851de72dad>
- docker <https://gist.github.com/7f441aa1a9ea317a89f6df6e6f61db32> (docker-edge ,docker_20_10)
- docker-gc <https://gist.github.com/201ecf9e545ce487136f60cb8043b858>
- fn-cli <https://gist.github.com/bb2ccbbf0439e9098a8b488370728501>
- grype <https://gist.github.com/be55f06517602d327860ae8545a8dfbc>
- nvidia-docker <https://gist.github.com/f2405b1ebb08f79cbfc98832693ad8ed>
- out-of-tree <https://gist.github.com/ab39203f38fb41e7a57869c4df413e0c>
- pipework <https://gist.github.com/8d7757b6a695b6eab9f0f6022e7510de>
- python38Packages.jupyter-repo2docker <https://gist.github.com/e06beda9f46583d328993aff07fe2545>
- python39Packages.jupyter-repo2docker <https://gist.github.com/aa61c9009c7379cc56eea207de72499a>

  1 package built successfully:

- tini

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/virtualization/tini/default.nix:14:3:
```
   |
14 |   patchPhase = "sed -i /tini-static/d CMakeLists.txt";
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/virtualization/tini/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
