From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test under clang
Date: Sat, 12 Aug 2023 23:38:03 +0000
Message-ID: <248537.rc1292544801@nixpkgs.nixlore.dev>
In-Reply-To: <248537.patch.70cea510a802@nixpkgs.nixlore.dev>
References: <248537@nixpkgs.nixlore.dev> <248537.patch.70cea510a802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248537#discussion_r1292544801
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
> @@ -21,22 +21,30 @@ stdenv.mkDerivation rec {
> [...]
> +      ] ++ lib.optionals stdenv.cc.isClang [
> +        # Clang optimizes an expected allocation away.
> +        # See https://github.com/google/glog/issues/937
> +        "DeathNoAllocNewHook.logging"
> +      ] ++ lib.optionals stdenv.isDarwin [
> +        "logging_custom_prefix"
> +        "logging"
> +        "mock-log"

Unlike `ctest -E`, looks like the GTEST_FILTER needs the specific test case name:
```suggestion
        "LogBacktraceAt.DoesBacktraceAtRightLineWhenEnabled"
```

And `mock-log` seems to be segfaulting at init so unfortunately I think we would need a separate mechanism to disable that test file entirely, such as `ctest -E` as is done [here](https://github.com/NixOS/nixpkgs/blob/857f57ffd8202674eeaf602004a987c32efc0773/pkgs/tools/misc/hdf4/default.nix#L107-L115)

With `LogBacktraceAt.DoesBacktraceAtRightLineWhenEnabled` and `mock-log` disabled, all the remaining tests pass for me on x86_64-darwin
