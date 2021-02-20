From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 4.6.2 -> 4.6.3
Date: Sat, 20 Feb 2021 21:44:41 +0000
Message-ID: <113832.c782754045@nixpkgs.nixlore.dev>
In-Reply-To: <113832@nixpkgs.nixlore.dev>
References: <113832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113832#issuecomment-782754045
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113832` at 0f9a5212 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gdu <https://gist.github.com/299d1b39469b0bb9ce0cfdfd0489b1e4>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/system/gdu/default.nix:20:3:
```
   |
20 |   buildFlagsArray = [ "-ldflags=-s -w -X github.com/dundee/gdu/build.Version=${version}" ];
   |   ^
```
