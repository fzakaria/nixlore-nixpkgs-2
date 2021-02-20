From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeseal: 0.14.1 -> 0.15.0
Date: Sat, 20 Feb 2021 23:57:27 +0000
Message-ID: <113844.c782767671@nixpkgs.nixlore.dev>
In-Reply-To: <113844@nixpkgs.nixlore.dev>
References: <113844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113844#issuecomment-782767671
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113844` at a6cff407 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kubeseal <https://gist.github.com/49c890b078e6f0397b88deda63a3c330>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/kubeseal/default.nix:20:3:
```
   |
20 |   buildFlagsArray = [ "-ldflags=-s -w -X main.VERSION=${version}" ];
   |   ^
```
