From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentry-native: 0.4.11 -> 0.4.12
Date: Tue, 17 Aug 2021 19:52:57 +0000
Message-ID: <134241.c900586330@nixpkgs.nixlore.dev>
In-Reply-To: <134241@nixpkgs.nixlore.dev>
References: <134241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134241#issuecomment-900586330
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134241` at f16d4540 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sentry-native

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/sentry-native/default.nix:15:3:
```
   |
15 |   buildInputs = [ curl breakpad pkg-config ];
   |   ^
```
