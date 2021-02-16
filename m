From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm: 3.1.8 -> 3.1.11
Date: Tue, 16 Feb 2021 11:41:36 +0000
Message-ID: <113296.c779782335@nixpkgs.nixlore.dev>
In-Reply-To: <113296@nixpkgs.nixlore.dev>
References: <113296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113296#issuecomment-779782335
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113296` at d035547f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- clementine <https://gist.github.com/adb1c523ac490dd0df3502e1691fd0d4>

  1 package built:

- projectm <https://gist.github.com/dc2deda3e292e8010163554d2371ce69>

  2 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/applications/audio/projectm/default.nix:43:3:
```
   |
43 |   fixupPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/projectm/default.nix:57:5:
```
   |
57 |     license = lib.licenses.lgpl21;
   |     ^
```
