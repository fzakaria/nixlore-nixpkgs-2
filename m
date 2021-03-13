From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.8.2 -> 2.12.9.0
Date: Sat, 13 Mar 2021 20:57:14 +0000
Message-ID: <116243.c798784606@nixpkgs.nixlore.dev>
In-Reply-To: <116243@nixpkgs.nixlore.dev>
References: <116243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116243#issuecomment-798784606
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116243` at 57923f1d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- calc <https://gist.github.com/6f309484218e57b8904a69c538d2baf9>

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/math/calc/default.nix:23:3:
```
   |
23 |   buildInputs = [ util-linux ]
   |   ^
```
