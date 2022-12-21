From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.20
Date: Wed, 21 Dec 2022 07:46:39 +0000
Message-ID: <203582.c1360963885@nixpkgs.nixlore.dev>
In-Reply-To: <203582@nixpkgs.nixlore.dev>
References: <203582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203582#issuecomment-1360963885
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 203582` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- otel-cli

Still seems to have some issues on darwin for me:
```
...
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/djm/.cache/nixpkgs-review/pr-203582/build.nix
error: builder for '/nix/store/61w0y652xjg3kac2hbpmfmgr9vffqhhc-otel-cli-0.0.20.drv' failed with exit code 1;
       last 10 log lines:
       >
       > goroutine 19 [running]:
       > github.com/equinix-labs/otel-cli_test.runOtelCli(_, {{0x17a0198, 0x12}, {{0x1cf5380, 0x1, 0x1}, 0xc000403590, 0x0, 0x0, 0x0, ...}, ...})
       >    /private/tmp/nix-build-otel-cli-0.0.20.drv-0/source/main_test.go:311 +0x3b4
       > github.com/equinix-labs/otel-cli_test.runFixture(_, {{0x17a0198, 0x12}, {{0x1cf5380, 0x1, 0x1}, 0xc000403590, 0x0, 0x0, 0x0, ...}, ...}, ...)
       >     /private/tmp/nix-build-otel-cli-0.0.20.drv-0/source/main_test.go:128 +0x9e
       > created by github.com/equinix-labs/otel-cli_test.TestOtelCli
       >       /private/tmp/nix-build-otel-cli-0.0.20.drv-0/source/main_test.go:108 +0x665
       > FAIL       github.com/equinix-labs/otel-cli        0.026s
       > FAIL
       For full logs, run 'nix log /nix/store/61w0y652xjg3kac2hbpmfmgr9vffqhhc-otel-cli-0.0.20.drv'.
error: 1 dependencies of derivation '/nix/store/ivvza7qnl4pi27h8hips6q6lkhc1lihj-review-shell.drv' failed to build
```
