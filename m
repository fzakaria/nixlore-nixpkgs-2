From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.mod_perl2: fix build on perl-5.34.0, add nixos test
Date: Fri, 13 Aug 2021 17:05:02 +0000
Message-ID: <133768.c898600869@nixpkgs.nixlore.dev>
In-Reply-To: <133768@nixpkgs.nixlore.dev>
References: <133768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133768#issuecomment-898600869
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133768` at c4095d0e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- perl532Packages.GoferTransporthttp
- perl532Packages.libapreq2
- perl532Packages.mod_perl2
- perl534Packages.GoferTransporthttp
- perl534Packages.libapreq2
- perl534Packages.mod_perl2

--------

Result of `nixpkgs-review pr 133768` at a582f58b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- perl532Packages.GoferTransporthttp
- perl532Packages.libapreq2
- perl532Packages.mod_perl2
- perl534Packages.GoferTransporthttp
- perl534Packages.libapreq2
- perl534Packages.mod_perl2

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/apache-modules/mod_perl/default.nix:17:3:
```
   |
17 |   buildInputs = [ apacheHttpd perl ];
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/http/apache-modules/mod_perl/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/http/apache-modules/mod_perl/default.nix:17:3:
```
   |
17 |   buildInputs = [ apacheHttpd perl ];
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/http/apache-modules/mod_perl/default.nix:18:3:
```
   |
18 |   buildPhase = ''
   |   ^
```
