From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.18.8 -> 0.18.9
Date: Sun, 14 Feb 2021 09:36:14 +0000
Message-ID: <113097.c778752433@nixpkgs.nixlore.dev>
In-Reply-To: <113097@nixpkgs.nixlore.dev>
References: <113097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113097#issuecomment-778752433
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113097` at 12bcbda6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tilt <https://gist.github.com/15bc1294b99532a30c27e8460a014c55>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/tilt/default.nix:20:3:
```
   |
20 |   buildFlagsArray = [ "-ldflags=-X main.version=${version}" ];
   |   ^
```
