From: "waynevanson" <waynevanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: from 0.13.0 to 0.18.1
Date: Thu, 06 Apr 2023 12:48:52 +0000
Message-ID: <224814.rc1159754757@nixpkgs.nixlore.dev>
In-Reply-To: <224814.rc1159074423@nixpkgs.nixlore.dev>
References: <224814@nixpkgs.nixlore.dev> <224814.rc1159074423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224814#discussion_r1159754757
X-GitHub-Login: waynevanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -10,13 +10,13 @@
> [...]
>      owner = pname;
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-JwrTwCn4qXcjXjy4cPYM3WCblJS0J5Xxnc6WESMwCpU=";
> +    sha256 = "sha256-un+GQflxhMHCMH5UEeUVsYx59ryn7MR4ApooeOuhccc=";
>    };
>  
>    cargoSha256 = "sha256-p3q5S6IFQQgNp/MHGSUE1DVLFyMLWDTv/dxrUACKSWo=";

I haven't found anything I can get the hash from. Nothing is telling me what the new hash could be. Any ideas with this information?

This as far as I can get, wishing to become more helpful soon.

I also discovered this.
Today is April 6 so none of these are from the builds I've done.

`ls` nix store for cargo-lambda
```
[nix-shell:~/.cache/nixpkgs-review/rev-b7a1580b29ce12b4060f0fe4a768a726ea12615b-1]$ ll /nix/store/*cargo-lambda*
-rw------- 1 root root    0 Apr  5 17:52 /nix/store/05pcykb3lafvflsnp50xkm0d93zsijf5-cargo-lambda-0.18.1-vendor.tar.gz.lock
-r--r--r-- 1 root root 3513 Jan  1  1970 /nix/store/07gk1av9h3pcznmdvfyg62ia7qbmjzph-cargo-lambda-0.18.1.drv
-r--r--r-- 1 root root 4093 Jan  1  1970 /nix/store/08srishyd7blg0w08m7acdwqdxscc6la-cargo-lambda-0.18.1-vendor.tar.gz.drv
-r--r--r-- 1 root root 4093 Jan  1  1970 /nix/store/8x0szq1qp0lll9fazxwskh2inmhiwi4s-cargo-lambda-0.13.0-vendor.tar.gz.drv
-r--r--r-- 1 root root 3513 Jan  1  1970 /nix/store/8x8pgga2hb1jkjyjhcij8m2yn9i1aa5p-cargo-lambda-0.13.0.drv
-r--r--r-- 1 root root 3369 Jan  1  1970 /nix/store/ahpp6lzn3dz1a3hx5v4f690nds0a4ahy-cargo-lambda-0.18.1.drv
-rw------- 1 root root    0 Apr  5 22:01 /nix/store/alwr2c920b66p46qhfki4c10xrllrf4r-cargo-lambda-0.18.1-vendor.tar.gz.lock
-r--r--r-- 1 root root 4093 Jan  1  1970 /nix/store/cyjsrhc7xm705xmny7kkwi3v2y55pg0f-cargo-lambda-0.18.1-vendor.tar.gz.drv
-r--r--r-- 1 root root 4093 Jan  1  1970 /nix/store/l0p8mchk29666apdy106p38fxn4d5azj-cargo-lambda-0.18.1-vendor.tar.gz.drv
-r--r--r-- 1 root root 3513 Jan  1  1970 /nix/store/p5pwzwpsbkkx1c0rh0bls35xbpjlgyh4-cargo-lambda-0.18.1.drv

/nix/store/zsnx8h1aa8csnri0d5q5sqb6hva8ym89-cargo-lambda-0.13.0:
total 476
dr-xr-xr-x   3 root root     4096 Jan  1  1970 ./
drwxrwxr-t 629 root nixbld 475136 Apr  6 21:38 ../
dr-xr-xr-x   2 root root     4096 Jan  1  1970 bin/

```
Build
```
nixpkgs git:(update/cargo-lambda) nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/wayne/.cache/nixpkgs-review/rev-b7a1580b29ce12b4060f0fe4a768a726ea12615b/nixpkgs 0a5c42df2a9bdee2814761565b15b54873340e27
Preparing worktree (detached HEAD 0a5c42df2a9)
Updating files: 100% (34361/34361), done.
HEAD is now at 0a5c42df2a9 Merge pull request #223835 from maxammann/fix-tracy-macos
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/wayne/.cache/nixpkgs-review/rev-b7a1580b29ce12b4060f0fe4a768a726ea12615b/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff b7a1580b29ce12b4060f0fe4a768a726ea12615b
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/wayne/.cache/nixpkgs-review/rev-b7a1580b29ce12b4060f0fe4a768a726ea12615b/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
cargo-lambda (0.13.0 → 0.18.1)

$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/wayne/.cache/nixpkgs-review/rev-b7a1580b29ce12b4060f0fe4a768a726ea12615b/build.nix
error: builder for '/nix/store/l0p8mchk29666apdy106p38fxn4d5azj-cargo-lambda-0.18.1-vendor.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       > source = "git+https://github.com/rust-lang/cargo#c6c69cde0dc92cecc1f92d03b92dc7cd47d8e6a2"
       > source = "git+https://github.com/rust-lang/cargo#c6c69cde0dc92cecc1f92d03b92dc7cd47d8e6a2"
       > source = "git+https://github.com/rust-lang/cargo#c6c69cde0dc92cecc1f92d03b92dc7cd47d8e6a2"
       > source = "git+https://github.com/rust-lang/cargo#c6c69cde0dc92cecc1f92d03b92dc7cd47d8e6a2"
       >
       > ERROR: The Cargo.lock contains git dependencies
       >
       > This is currently not supported in the fixed-output derivation fetcher.
       > Use cargoLock.lockFile / importCargoLock instead.
       >
       For full logs, run 'nix log /nix/store/l0p8mchk29666apdy106p38fxn4d5azj-cargo-lambda-0.18.1-vendor.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/ahpp6lzn3dz1a3hx5v4f690nds0a4ahy-cargo-lambda-0.18.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0bvmm04136ivg916h9zf11gn35b55b76-review-shell.drv' failed to build
1 package failed to build:
cargo-lambda

error: build log of '/nix/store/ahpp6lzn3dz1a3hx5v4f690nds0a4ahy-cargo-lambda-0.18.1.drv!*' is not available
error: build log of '/nix/store/mssk412yvxbrygggxw4hn4qziy07p09n-cargo-lambda-0.18.1' is not available
$ /nix/store/0sxbaj71c4c4n43qhdxm31f56gjalksw-nix-2.13.3/bin/nix-shell /home/wayne/.cache/nixpkgs-review/rev-b7a1580b29ce12b4060f0fe4a768a726ea12615b/shell.nix
```
