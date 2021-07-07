From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpick: init at 0.2.6
Date: Wed, 07 Jul 2021 13:49:58 +0000
Message-ID: <129516.c875620962@nixpkgs.nixlore.dev>
In-Reply-To: <129516@nixpkgs.nixlore.dev>
References: <129516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129516#issuecomment-875620962
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129516` at b812e964 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gpick

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/gpick/default.nix:16:3:
```
   |
16 |   buildInputs = [ boost pkg-config gtk3 ragel lua ];
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/misc/gpick/default.nix:4:3:
```
  |
4 |   name = "gpick";
  |   ^
```
Near pkgs/tools/misc/gpick/default.nix:5:3:
```
  |
5 |   version = "0.2.6";
  |   ^
```
