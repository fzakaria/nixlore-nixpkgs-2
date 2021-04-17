From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sta: unstable-2016-01-25 -> unstable-2020-05-10
Date: Sat, 17 Apr 2021 16:49:10 +0000
Message-ID: <119722.c821852327@nixpkgs.nixlore.dev>
In-Reply-To: <119722@nixpkgs.nixlore.dev>
References: <119722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119722#issuecomment-821852327
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119722` at fb9c0867 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sta

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoreconfHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/sta/default.nix:18:3:
```
   |
18 |   buildInputs = [ autoreconfHook ];
   |   ^
```
