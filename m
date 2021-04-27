From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catgirl: 1.6 -> 1.7
Date: Tue, 27 Apr 2021 18:58:13 +0000
Message-ID: <120894.c827842049@nixpkgs.nixlore.dev>
In-Reply-To: <120894@nixpkgs.nixlore.dev>
References: <120894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120894#issuecomment-827842049
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120894` at 7427bed0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
