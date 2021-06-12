From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin xz is broken in unstable
Date: Sat, 12 Jun 2021 00:58:13 +0000
Message-ID: <126617.c859973314@nixpkgs.nixlore.dev>
In-Reply-To: <126617@nixpkgs.nixlore.dev>
References: <126617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126617#issuecomment-859973314
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal reproducer:
`nix-build pkgs/stdenv/darwin/make-bootstrap-tools.nix -A test-pkgs.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.xz`

Bisected to https://github.com/NixOS/nixpkgs/commit/4a2698221baa64754258e8a24706b4c1aeadf59a

Relevant snippet of config.log:
```
 165   │ configure:5938: checking for clang option to accept ISO C99
 166   │ configure:6087: clang  -c -g -O2  conftest.c >&5
 167   │ conftest.c:42:10: fatal error: 'stdbool.h' file not found
 168   │ #include <stdbool.h>
 169   │          ^~~~~~~~~~~
 170   │ 1 error generated.
 171   │ configure:6087: $? = 1
```
cc @toonn
