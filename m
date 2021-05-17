From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb: 3.3.1 -> 5.1.0
Date: Mon, 17 May 2021 21:24:27 +0000
Message-ID: <123409.c842651124@nixpkgs.nixlore.dev>
In-Reply-To: <123409@nixpkgs.nixlore.dev>
References: <123409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123409#issuecomment-842651124
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123409` at b8a997a7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- tests.trivial
- woeusb

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/woeusb/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/media/' doesn't match anything in file '/nix/store/hxhmmdv6lxkbai6yi0rga4lvlaawhsgw-woeusb-5.1.0/bin/woeusb'
Near pkgs/tools/misc/woeusb/default.nix:47:0:
```
   |
47 |     description = "Create bootable USB disks from Windows ISO images";
   | ^
```
