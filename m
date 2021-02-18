From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tendermint: 0.34.4 -> 0.34.7
Date: Thu, 18 Feb 2021 17:24:35 +0000
Message-ID: <113614.c781506739@nixpkgs.nixlore.dev>
In-Reply-To: <113614@nixpkgs.nixlore.dev>
References: <113614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113614#issuecomment-781506739
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113614` at 9e4364ee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tendermint <https://gist.github.com/f6d20afe63b347e901c4a8f3d66cd41f>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/networking/tendermint/default.nix:20:3:
```
   |
20 |   buildFlagsArray = [ "-ldflags=-s -w -X github.com/tendermint/tendermint/version.GitCommit=${src.rev}" ];
   |   ^
```
