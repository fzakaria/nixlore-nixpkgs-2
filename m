From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fswatch: 1.15.0 -> 1.16.0
Date: Thu, 03 Jun 2021 18:19:49 +0000
Message-ID: <125531.c854081311@nixpkgs.nixlore.dev>
In-Reply-To: <125531@nixpkgs.nixlore.dev>
References: <125531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125531#issuecomment-854081311
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125531` at 3fac09bb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fswatch

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/fswatch/default.nix:24:3:
```
   |
24 |   buildInputs = [ gettext libtool texinfo ];
   |   ^
```
