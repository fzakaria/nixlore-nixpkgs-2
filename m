From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitjacker: 0.0.2 -> 0.0.3
Date: Thu, 25 Feb 2021 10:36:54 +0000
Message-ID: <114339.c785795193@nixpkgs.nixlore.dev>
In-Reply-To: <114339@nixpkgs.nixlore.dev>
References: <114339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114339#issuecomment-785795193
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114339` at 504044c7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gitjacker <https://gist.github.com/d2f416a0ceed2385b66cde5a66a8b799>

  1 suggestion:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- git-2.30.0

Near pkgs/tools/security/gitjacker/default.nix:23:3:
```
   |
23 |   checkInputs = [ git ];
   |   ^
```
Near pkgs/tools/security/gitjacker/default.nix:21:3:
```
   |
21 |   propagatedBuildInputs = [ git ];
   |   ^
```
