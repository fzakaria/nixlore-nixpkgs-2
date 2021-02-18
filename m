From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxctl: 1.21.1 -> 1.21.2
Date: Thu, 18 Feb 2021 08:21:34 +0000
Message-ID: <113561.c781144914@nixpkgs.nixlore.dev>
In-Reply-To: <113561@nixpkgs.nixlore.dev>
References: <113561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113561#issuecomment-781144914
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113561` at 6669fc24 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fluxctl <https://gist.github.com/55d2b88faec518f54c6f4ca26278b887>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/fluxctl/default.nix:22:3:
```
   |
22 |   buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];
   |   ^
```
