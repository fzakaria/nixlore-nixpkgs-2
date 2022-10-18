From: "ryanorendorff" <ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Tue, 18 Oct 2022 04:21:11 +0000
Message-ID: <188322.c1281795613@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1281795613
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones if you think this PR is ready to merge it would seem valuable to do so regardless of the 5.0.1 release; this PR most certainly moves yabai much closer to the more recent release. 

I tried to briefly compile yabai 5.0.1 with just a source change but there is a missing symbol error.

On Intel:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/9nq5cb2gn1q1j0jbz3ypmcii371gq4al-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j12 SHELL=/nix/store/n63wlghd6cczckb9ymkgxz2pahlfvspk-bash-5.1-p16/bin/bash
rm -rf ./bin
xcrun clang ./src/osax/payload.m -shared -fPIC -O2 -mmacosx-version-min=11.0 -arch x86_64  -o ./src/osax/payload -F/System/Library/PrivateFrameworks -framework SkyLight -framework Foundation -framework Carbon
xcrun clang ./src/osax/payload.m -shared -fPIC -O2 -mmacosx-version-min=11.0 -arch x86_64  -o ./src/osax/payload -F/System/Library/PrivateFrameworks -framework SkyLight -framework Foundation -framework Carbon
Undefined symbols for architecture x86_64:
  "_objc_alloc_init", referenced from:
Undefined symbols for architecture x86_64:
  "_objc_alloc_init", referenced from:
      ___do_space_create_block_invoke in payload-706d50.o
      ___do_space_create_block_invoke in payload-3ecc5d.o
ld: symbol(s) not found for architecture x86_64
ld: symbol(s) not found for architecture x86_64
clang-11clang-11: : error: errorlinker command failed with exit code 1 (use -v to see invocation):
linker command failed with exit code 1 (use -v to see invocation)
make: *** [makefile:23: src/osax/loader_bin.c] Error 1
make: *** Waiting for unfinished jobs....
make: *** [makefile:23: src/osax/payload_bin.c] Error 1
```
