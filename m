From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfpm: 2.2.3 -> 2.2.4
Date: Thu, 11 Feb 2021 20:27:30 +0000
Message-ID: <112814.c777767848@nixpkgs.nixlore.dev>
In-Reply-To: <112814@nixpkgs.nixlore.dev>
References: <112814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112814#issuecomment-777767848
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112814` at 7c60ab16 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nfpm <https://gist.github.com/365e60a7d1abe2f6d0b129001fc6850e>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/package-management/nfpm/default.nix:18:3:
```
   |
18 |   buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];
   |   ^
```
