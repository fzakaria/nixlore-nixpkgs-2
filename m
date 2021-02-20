From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cointop: 1.6.0 -> 1.6.2
Date: Sat, 20 Feb 2021 20:23:17 +0000
Message-ID: <113821.c782744165@nixpkgs.nixlore.dev>
In-Reply-To: <113821@nixpkgs.nixlore.dev>
References: <113821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113821#issuecomment-782744165
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113821` at f3074fb6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cointop <https://gist.github.com/1fa62969bb9c22c6eb27eca99fc41354>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/misc/cointop/default.nix:16:3:
```
   |
16 |   buildFlagsArray = [ "-ldflags=-s -w -X ${goPackagePath}/cointop.version=${version}" ];
   |   ^
```
