From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: 1.7.4 -> 1.7.5
Date: Fri, 12 Feb 2021 01:54:10 +0000
Message-ID: <112844.c777916571@nixpkgs.nixlore.dev>
In-Reply-To: <112844@nixpkgs.nixlore.dev>
References: <112844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112844#issuecomment-777916571
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112844` at 00942c37 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bazelisk <https://gist.github.com/9dac4fabd9f19bf459a4ab181bfc1341>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/tools/bazelisk/default.nix:18:3:
```
   |
18 |   buildFlagsArray = [ "-ldflags=-s -w -X main.BazeliskVersion=${version}" ];
   |   ^
```
