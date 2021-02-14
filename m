From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tendermint: 0.34.3 -> 0.34.4
Date: Sun, 14 Feb 2021 08:40:51 +0000
Message-ID: <113094.c778746534@nixpkgs.nixlore.dev>
In-Reply-To: <113094@nixpkgs.nixlore.dev>
References: <113094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113094#issuecomment-778746534
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113094` at 6a2520f8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tendermint <https://gist.github.com/ac453a12e245028e1b21631e9964d267>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/networking/tendermint/default.nix:20:3:
```
   |
20 |   buildFlagsArray = [ "-ldflags=-s -w -X github.com/tendermint/tendermint/version.GitCommit=${src.rev}" ];
   |   ^
```
