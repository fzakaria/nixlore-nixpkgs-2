From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodulemd: 2.12.1 -> 2.13.0
Date: Sat, 10 Jul 2021 16:41:28 +0000
Message-ID: <129857.c877666476@nixpkgs.nixlore.dev>
In-Reply-To: <129857@nixpkgs.nixlore.dev>
References: <129857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129857#issuecomment-877666476
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129857` at 3703267b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- libmodulemd

  6 packages built successfully:

- createrepo_c
- libdnf
- microdnf
- python38Packages.libmodulemd
- python39Packages.libmodulemd
- rpm-ostree

--------

Result of `nixpkgs-review pr 129857` at 3703267b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- libmodulemd

  6 packages built successfully:

- createrepo_c
- libdnf
- microdnf
- python38Packages.libmodulemd
- python39Packages.libmodulemd
- rpm-ostree

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rpm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libmodulemd/default.nix:51:3:
```
   |
51 |   buildInputs = [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libmodulemd/default.nix:73:5:
```
   |
73 |     maintainers = with maintainers; [ ];
   |     ^
```
