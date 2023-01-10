From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Tue, 10 Jan 2023 21:27:14 +0000
Message-ID: <207552.c1377892575@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1377892575
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some progress.  With
```
let
    staging = import (builtins.fetchTarball "https://github.com/nixos/nixpkgs/tarball/staging-next") { config = config.nixpkgs.config; };
    llvm15 = import (builtins.fetchTarball
    "https://github.com/rrbutani/nixpkgs/tarball/feature/llvm-15") {
    config = config.nixpkgs.config; };
in
  ...

```
and
```
hardware.opengl.package = (staging.mesa.override { llvmPackages = llvm15.llvmPackages_15; }).drivers;
```
it compiles the LLVM parts correctly.  Mesa itself fails:
```
Dependency LLVMSPIRVLib found: NO found 14.0.0.0 but need: '>= 15.0' ; matched: '>= 8.0.1.3', '< 15.1'
Run-time dependency llvmspirvlib found: NO 

meson.build:1895:2: ERROR: Dependency lookup for LLVMSPIRVLib with
method 'pkgconfig' failed: Invalid version, need 'LLVMSPIRVLib' ['>= 15.0'] found '14.0.0.0'.
```
I probably need to override a few more things, but I feel that I am on
the right track.
