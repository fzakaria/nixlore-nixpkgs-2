From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: set ldflags, install zsh completion
Date: Sun, 14 Feb 2021 00:14:33 +0000
Message-ID: <113043.c778697490@nixpkgs.nixlore.dev>
In-Reply-To: <113043@nixpkgs.nixlore.dev>
References: <113043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113043#issuecomment-778697490
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113043` at b3fce659 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- packer <https://gist.github.com/9b27af33470bb95913151b73d8f9848f>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/tools/packer/default.nix:17:3:
```
   |
17 |   buildFlagsArray = [ "-ldflags=-s -w" ];
   |   ^
```
