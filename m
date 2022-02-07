From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Mon, 07 Feb 2022 21:16:51 +0000
Message-ID: <158076.c1031933536@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1031933536
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a small test:
```
# nix-shell -p stdenv.cc --pure --run "clang++ -fuse-ld=lld /dev/null"                    
clang-7: error: invalid linker name in argument '-fuse-ld=lld'
# nix-shell -p stdenv.cc -p llvmPackages.lld --pure --run "clang++ -fuse-ld=lld /dev/null"
ld64.lld: warning: ignoring unknown argument: -no_uuid
ld64.lld: warning: -sdk_version is required when emitting min version load command.  Setting sdk version to match provided min version
Cannot open /dev/null: Exec format error
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
It would seem like just having lld in the $PATH should be enough.

From my experience with bazel, the rules_cc doesn't even use clang++, it always calls clang. So I'd guess you are dealing with some other build system. A useful check would be to run `grep -r fuse-ld=lld /nix/store` to see which tool sets that option.
