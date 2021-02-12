From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.11.0 -> 1.12.0
Date: Fri, 12 Feb 2021 03:28:45 +0000
Message-ID: <112850.c777945793@nixpkgs.nixlore.dev>
In-Reply-To: <112850@nixpkgs.nixlore.dev>
References: <112850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112850#issuecomment-777945793
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112850` at 16e3338a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gopass <https://gist.github.com/56957f00702b121d91dc796fd2c1c971>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/security/gopass/default.nix:33:3:
```
   |
33 |   buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version} -X main.commit=${src.rev}" ];
   |   ^
```
