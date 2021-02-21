From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-limit: 0.0.5 -> 0.0.6, shellhub-agent: 0.5.1 -> 0.5.2
Date: Sun, 21 Feb 2021 00:23:46 +0000
Message-ID: <113847.c782770670@nixpkgs.nixlore.dev>
In-Reply-To: <113847@nixpkgs.nixlore.dev>
References: <113847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113847#issuecomment-782770670
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113847` at f2d739f6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- cargo-limit <https://gist.github.com/d2e590879f1e9a028df458d70ede17c6>
- shellhub-agent <https://gist.github.com/4eeac6fddf2738d9c7fa003eb6c8ac62>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/shellhub-agent/default.nix:23:3:
```
   |
23 |   buildFlagsArray = [ "-ldflags=-s -w -X main.AgentVersion=v${version}" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 113847` at f2d739f6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- cargo-limit <https://gist.github.com/a991e2026933b4b59dc0136bb03c151d>
- shellhub-agent <https://gist.github.com/6f08bdf5410ac2a8057c0c7b1b8c0d26>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/shellhub-agent/default.nix:23:3:
```
   |
23 |   buildFlagsArray = [ "-ldflags=-s -w -X main.AgentVersion=v${version}" ];
   |   ^
```
