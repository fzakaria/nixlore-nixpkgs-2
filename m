From: "LogicalOverflow" <LogicalOverflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_15: Building with `clang++` using `libcxx`/`-stdlib=libc++` fails
Date: Wed, 15 Feb 2023 17:31:26 +0000
Message-ID: <214524.c1431745905@nixpkgs.nixlore.dev>
In-Reply-To: <214524@nixpkgs.nixlore.dev>
References: <214524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1431745905
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! Building from the PR-branch now no longer fails in the way I described and the example works for me again.

I have now found a new issue, tho: Importing `cxxlib.h` fails with:
```
/nix/store/qwnvng0cbyx0bijm654jpmpl0516hfhx-libcxxabi-15.0.7-dev/include/cxxabi.h:20:10: fatal error: '__cxxabi_config.h' file not found
```
For example, this `main.cpp` causes this error (using the same flake as above, just built from the PR branch).
```c
#include<cxxabi.h>
int main() {}
```
I was able to work around this, by adding
```bash
install -m 644 ../../${pname}/include/__cxxabi_config.h "$dev/include"
```
to the end of the `postInstall` phase of  `libcxxabi` locally, but I am not sure if that's the right approach here.
