From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightspark: 0.8.2 -> 0.8.4
Date: Tue, 09 Feb 2021 12:42:53 +0000
Message-ID: <112508.c775909209@nixpkgs.nixlore.dev>
In-Reply-To: <112508@nixpkgs.nixlore.dev>
References: <112508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112508#issuecomment-775909209
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112508` at 1fcff898 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lightspark <https://gist.github.com/53dc59871c1a8d792f03f573c0c51f5c>

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/misc/lightspark/default.nix:17:3:
```
   |
17 |   patchPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/misc/lightspark/default.nix:31:5:
```
   |
31 |     license = licenses.lgpl3;
   |     ^
```
