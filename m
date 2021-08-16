From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxt-app: 1.32 -> 1.33
Date: Mon, 16 Aug 2021 23:49:37 +0000
Message-ID: <134173.c899889903@nixpkgs.nixlore.dev>
In-Reply-To: <134173@nixpkgs.nixlore.dev>
References: <134173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134173#issuecomment-899889903
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134173` at 4dcf21d9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mxt-app

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/mxt-app/default.nix:15:3:
```
   |
15 |   buildInputs = [ libtool ];
   |   ^
```
