From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfsec: 0.38.3 -> 0.38.4
Date: Thu, 18 Feb 2021 17:47:52 +0000
Message-ID: <113617.c781522563@nixpkgs.nixlore.dev>
In-Reply-To: <113617@nixpkgs.nixlore.dev>
References: <113617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113617#issuecomment-781522563
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113617` at 329b71ae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tfsec <https://gist.github.com/33da919fa1a296a52090758781c3d76b>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/tools/analysis/tfsec/default.nix:16:3:
```
   |
16 |   buildFlagsArray = [ "-ldflags=-s -w -X ${goPackagePath}/version.Version=${version}" ];
   |   ^
```
