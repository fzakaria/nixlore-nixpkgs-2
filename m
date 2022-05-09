From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapGAppsHook taints build environment with wrong/its stdenv
Date: Mon, 09 May 2022 23:38:05 +0000
Message-ID: <172249.c1121688361@nixpkgs.nixlore.dev>
In-Reply-To: <172249@nixpkgs.nixlore.dev>
References: <172249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172249#issuecomment-1121688361
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that `cc` was added to `makeBinaryWrapper`'s `deps` in https://github.com/NixOS/nixpkgs/pull/150079. Removing it makes your reproducer give the expected output.

It was apparently added to fix issues on aarch64-darwin, though the error logs are gone. I'll try to reproduce the errors in a test PR.

[EDIT](https://logs.nix.ci/?key=nixos/nixpkgs.172257&attempt_id=9c656067-1e07-4417-bae8-3645e8ac7002):
```
libc++abi: terminating with uncaught exception of type std::runtime_error: Failed to spawn codesign_allocate: No such file or directory
/nix/store/0zrljp1ph80sz8qdr27w4cc4s8dphbas-post-link-sign-hook: line 2: 84994 Abort trap: 6           CODESIGN_ALLOCATE=codesign_allocate /nix/store/wa5xzmvj3a1hg751p9dicy6jgalbbjc3-sigtool-0.1.2/bin/codesign -f -s - "$linkerOutput"
collect2: error: ld returned 134 exit status
```

ping @bergkvist
