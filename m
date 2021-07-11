From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-devel-docs: 40.0 -> 40.3
Date: Sun, 11 Jul 2021 12:07:10 +0000
Message-ID: <129929.c877788297@nixpkgs.nixlore.dev>
In-Reply-To: <129929@nixpkgs.nixlore.dev>
References: <129929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129929#issuecomment-877788297
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129929` at 1884bf77 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnome.gnome-devel-docs

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

intltool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/gnome/devtools/gnome-devel-docs/default.nix:16:3:
```
   |
16 |   buildInputs = [ intltool itstool libxml2 ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`fdl12` is a deprecated license, please check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome/devtools/gnome-devel-docs/default.nix:22:5:
```
   |
22 |     license = licenses.fdl12;
   |     ^
```
