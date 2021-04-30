From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.7.17 -> 0.7.19
Date: Fri, 30 Apr 2021 21:35:47 +0000
Message-ID: <121327.c830413580@nixpkgs.nixlore.dev>
In-Reply-To: <121327@nixpkgs.nixlore.dev>
References: <121327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121327#issuecomment-830413580
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121327` at 64d36402 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- libdnf
- libsolv
- microdnf
- rpm-ostree

--------

Result of `nixpkgs-review pr 121327` at 64d36402 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- libdnf
- libsolv
- microdnf
- rpm-ostree

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rpm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libsolv/default.nix:23:3:
```
   |
23 |   buildInputs = [ zlib expat rpm db ];
   |   ^
```
