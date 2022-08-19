From: "elliottslaughter" <elliottslaughter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terra: 1.0.4 -> 1.0.5
Date: Fri, 19 Aug 2022 17:45:24 +0000
Message-ID: <187065.c1220942545@nixpkgs.nixlore.dev>
In-Reply-To: <187065@nixpkgs.nixlore.dev>
References: <187065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187065#issuecomment-1220942545
X-GitHub-Login: elliottslaughter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestions. The pass rate is higher, but now we're failing with:

```
387/549 Test #387: objc.t ...........................***Failed    0.71 sec
error: unknown argument: '-frandom-seed=y8093rsnap'
ld: framework not found Foundation
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
llvm: 
stack traceback:
        [C]: in function 'saveobj'
        /tmp/nix-build-terra-1.0.5.drv-0/source/src/terralib.lua:4326: in function 'saveobj'
        objc.t:23: in main chunk
```

https://logs.nix.ci/?key=nixos/nixpkgs.187065&attempt_id=dba4afe8-89a7-4208-a71b-be6cebfefb6a

Something else we're missing associated with Objective-C? Any ideas?
