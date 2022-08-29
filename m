From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Mon, 29 Aug 2022 13:05:19 +0000
Message-ID: <188354.rc957299591@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc956008423@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc956008423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r957299591
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,44 @@
> [...]
> +  # Returns:
> +  #  [
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/routed.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/rwhod.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/talkd.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/timed.h"
> +  # ]
> +  findSuffix = suffix: dir: (builtins.filter

Actually, this was because `findSuffix` was accidentally copying everything into the store. I've applied `toString` to the `findSuffix` function argument, and now it's slightly more performant (or the same).

```
❯ hyperfine --warmup 5 'nix eval -f ./regexp.nix'
Benchmark 1: nix eval -f ./regexp.nix
  Time (mean ± σ):     402.5 ms ±   7.0 ms    [User: 178.8 ms, System: 226.9 ms]
  Range (min … max):   392.1 ms … 414.0 ms    10 runs

❯ hyperfine --warmup 5 'nix eval -f ./suffix.nix'
Benchmark 1: nix eval -f ./suffix.nix
  Time (mean ± σ):     392.1 ms ±   8.6 ms    [User: 161.6 ms, System: 233.6 ms]
  Range (min … max):   381.2 ms … 403.9 ms    10 runs
```
