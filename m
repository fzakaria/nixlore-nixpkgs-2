From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grip: 4.2.0 -> 4.2.1
Date: Mon, 31 May 2021 20:23:58 +0000
Message-ID: <125124.c851670760@nixpkgs.nixlore.dev>
In-Reply-To: <125124@nixpkgs.nixlore.dev>
References: <125124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125124#issuecomment-851670760
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125124` at 94321961 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- grip

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/grip/default.nix:13:3:
```
   |
13 |   buildInputs = [ gtk2 glib libgnome libgnomeui vte curl cdparanoia
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/grip/default.nix:24:5:
```
   |
24 |     license = lib.licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 125124` at 94321961 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- grip
