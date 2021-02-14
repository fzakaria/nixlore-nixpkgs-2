From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tfsec: 0.38.1 -> 0.38.2
Date: Sun, 14 Feb 2021 09:33:11 +0000
Message-ID: <113095.c778752147@nixpkgs.nixlore.dev>
In-Reply-To: <113095@nixpkgs.nixlore.dev>
References: <113095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113095#issuecomment-778752147
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113095` at 863e300e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tfsec <https://gist.github.com/6f9c99dee4b1c75ff7a3195775648a87>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/tools/analysis/tfsec/default.nix:16:3:
```
   |
16 |   buildFlagsArray = [ "-ldflags=-s -w -X ${goPackagePath}/version.Version=${version}" ];
   |   ^
```
