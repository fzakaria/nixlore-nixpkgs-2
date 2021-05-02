From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnixxml: fix build, enable tests, fix cross-compile
Date: Sun, 02 May 2021 20:29:00 +0000
Message-ID: <121533.c830867085@nixpkgs.nixlore.dev>
In-Reply-To: <121533@nixpkgs.nixlore.dev>
References: <121533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121533#issuecomment-830867085
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121533` at 13390c9b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dydisnix
- libnixxml

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

getopt is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libnixxml/default.nix:27:3:
```
   |
27 |   buildInputs = [ libxml2 gd.dev glib getopt libxslt nix ];
   |   ^
```
--------

Result of `nixpkgs-review pr 121533` at 13390c9b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dydisnix
- libnixxml
