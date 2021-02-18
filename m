From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.8.0 -> 0.8.1
Date: Thu, 18 Feb 2021 15:17:55 +0000
Message-ID: <113604.c781416245@nixpkgs.nixlore.dev>
In-Reply-To: <113604@nixpkgs.nixlore.dev>
References: <113604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113604#issuecomment-781416245
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113604` at 127ada73 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fluxcd <https://gist.github.com/8d8c885bc2ffea36b6e6b64c110e0388>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/fluxcd/default.nix:22:3:
```
   |
22 |   buildFlagsArray = [ "-ldflags=-s -w -X main.VERSION=${version}" ];
   |   ^
```
