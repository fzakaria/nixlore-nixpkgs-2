From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: init at 1.7.1
Date: Wed, 12 Jul 2023 07:32:32 +0000
Message-ID: <242829.c1631997540@nixpkgs.nixlore.dev>
In-Reply-To: <242829@nixpkgs.nixlore.dev>
References: <242829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242829#issuecomment-1631997540
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the macOS failure also locally:

```
shyim in nixpkgs on  master took 29s
❯ nix build .#mailpit
error: builder for '/nix/store/bv48lr1zpmrqmcgz76rv6wsjf9z8954p-mailpit-1.7.1-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/8m1c7m4crb0l1ycla901hbwfcd4xjpjl-source
       > source root is source
       > patching sources
       > Executing npmConfigHook
       > Configuring npm
       >
       > ERROR: no dependencies were specified
       > Hint: set `npmDeps` if using these hooks individually. If this is happening with `buildNpmPackage`, please open an issue.
       >
       For full logs, run 'nix log /nix/store/bv48lr1zpmrqmcgz76rv6wsjf9z8954p-mailpit-1.7.1-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/zfj7n6d3qmxwyxlzs9jz8fpznv1rjpvj-mailpit-1.7.1.drv' failed to build
```
