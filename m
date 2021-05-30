From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catgirl: 1.7 -> 1.8
Date: Sun, 30 May 2021 01:12:27 +0000
Message-ID: <124911.c850922700@nixpkgs.nixlore.dev>
In-Reply-To: <124911@nixpkgs.nixlore.dev>
References: <124911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124911#issuecomment-850922700
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124911` at 645446af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- catgirl

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

man is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/irc/catgirl/default.nix:13:3:
```
   |
13 |   buildInputs = [ libressl man ncurses ];
   |   ^
```
