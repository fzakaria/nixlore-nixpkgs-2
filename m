From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sentry-cli: 1.66.0 -> 1.68.0
Date: Wed, 18 Aug 2021 09:34:45 +0000
Message-ID: <134561.c900967922@nixpkgs.nixlore.dev>
In-Reply-To: <134561@nixpkgs.nixlore.dev>
References: <134561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134561#issuecomment-900967922
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134561` at d5b697b1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sentry-cli

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rpm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/build-support/rust/default.nix:125:3:
```
    |
125 |   buildInputs = buildInputs
    |   ^
```
- warning: unused-argument

Unused argument: `runCommand`.
Near pkgs/development/tools/sentry-cli/default.nix:11:3:
```
   |
11 | , runCommand
   |   ^
```
