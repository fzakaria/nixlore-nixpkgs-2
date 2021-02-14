From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cointop: 1.5.5 -> 1.6.0
Date: Sun, 14 Feb 2021 00:39:32 +0000
Message-ID: <113065.c778700169@nixpkgs.nixlore.dev>
In-Reply-To: <113065@nixpkgs.nixlore.dev>
References: <113065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113065#issuecomment-778700169
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113065` at d67c3f47 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cointop <https://gist.github.com/7333053350543dc117cb84a2b73269d8>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/misc/cointop/default.nix:16:3:
```
   |
16 |   buildFlagsArray = [ "-ldflags=-s -w -X ${goPackagePath}/cointop.version=${version}" ];
   |   ^
```
