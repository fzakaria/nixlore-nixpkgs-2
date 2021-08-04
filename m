From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 11.0.4 -> 11.0.5
Date: Wed, 04 Aug 2021 05:24:25 +0000
Message-ID: <132600.c892373226@nixpkgs.nixlore.dev>
In-Reply-To: <132600@nixpkgs.nixlore.dev>
References: <132600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132600#issuecomment-892373226
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132600` at fa1b0b5b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- groonga
- postgresql11Packages.pgroonga
- postgresql12Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql13Packages.pgroonga)

--------

Result of `nixpkgs-review pr 132600` at fa1b0b5b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- groonga
- postgresql11Packages.pgroonga
- postgresql12Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql13Packages.pgroonga)

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/search/groonga/default.nix:17:3:
```
   |
17 |   buildInputs = with lib;
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/servers/search/groonga/default.nix:33:5:
```
   |
33 |     license     = licenses.lgpl21;
   |     ^
```
