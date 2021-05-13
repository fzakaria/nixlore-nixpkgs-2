From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xarchiver: 0.5.4.14 -> 0.5.4.17
Date: Thu, 13 May 2021 17:59:35 +0000
Message-ID: <122848.c840730048@nixpkgs.nixlore.dev>
In-Reply-To: <122848@nixpkgs.nixlore.dev>
References: <122848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122848#issuecomment-840730048
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122848` at 681f2c26 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xarchiver

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/archivers/xarchiver/default.nix:27:5:
```
   |
27 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

intltool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/archivers/xarchiver/default.nix:16:3:
```
   |
16 |   buildInputs = [ gtk3 intltool libxslt ];
   |   ^
```
