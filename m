From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib-purple: init at 0.7.6
Date: Sat, 02 Jan 2021 00:31:26 +0000
Message-ID: <108181.c753409566@nixpkgs.nixlore.dev>
In-Reply-To: <108181@nixpkgs.nixlore.dev>
References: <108181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108181#issuecomment-753409566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108181` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- tdlib-purple

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

tdlib-purple.log:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/pidgin-plugins/tdlib-purple/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
[1;33mwarning: missing-phase-hooks[0m
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/pidgin-plugins/tdlib-purple/default.nix:22:3:
```
   |
22 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

The second comment about installPhase should not be included but right now everything is always included. Working on a fix.
