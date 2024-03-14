From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Update Darwin bootstrap files
Date: Thu, 14 Mar 2024 13:36:36 +0000
Message-ID: <222717.c1997479419@nixpkgs.nixlore.dev>
In-Reply-To: <222717@nixpkgs.nixlore.dev>
References: <222717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222717#issuecomment-1997479419
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on a couple of changes to update the bootstrap tools. I made some [modifications](https://github.com/NixOS/nixpkgs/pull/292043) to the llvm toolchain for versions 12+ and thus would like to drop llvm11. also, stdenvBuildTools is now broken on staging-next and unpinning llvm11 will fix.

- https://github.com/NixOS/nixpkgs/pull/295557
- https://github.com/NixOS/nixpkgs/pull/295558

So far i've only tested on x64 darwin with the sandbox enabled.

things i've done
1. unpin llvm11 and remove override so the tools will be built with current stdenv
2. add `@loader_path/.` to various libs that reference other libs. eg: libc++ references and re-exports libc++abi
3. add a couple checks to just validate that shared objects with an `@rpath`  contain the library in lib
4. use getDev, getLib, getBin when copying out of the packages. hopefully this minimizes breakage in the future
5. somewhat aligned the darwin make-bootstrap-tools.nix with the linux side
6. remove unneeded LLVM libs and tools to reduce overall size by more than 1/2. compressed tarball is about 40M

Tested on aarch64 and x64 darwin

thx
