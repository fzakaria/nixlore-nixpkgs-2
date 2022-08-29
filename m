From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Mon, 29 Aug 2022 12:44:45 +0000
Message-ID: <188354.rc957278036@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc956008423@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc956008423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r957278036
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

@alyssais I couldn't have been more incorrect about performance. I ran the benchmarks. Also, TIL about `lib.strings.escapeRegex`

```
❯ cat regexp.nix
(import ./. {}).lib.filesystem.find ".+\\.nix" ./.

❯ hyperfine --warmup 5 'nix eval -f ./regexp.nix'
Benchmark 1: nix eval -f ./regexp.nix
  Time (mean ± σ):     433.4 ms ±   7.0 ms    [User: 206.2 ms, System: 230.2 ms]
  Range (min … max):   425.3 ms … 449.4 ms    10 runs

❯ cat suffix.nix
(import ./. {}).lib.filesystem.findSuffix ".nix" ./.

❯ hyperfine --warmup 5 'nix eval -f ./suffix.nix'
Benchmark 1: nix eval -f ./suffix.nix
  Time (mean ± σ):      7.824 s ±  0.125 s    [User: 1.379 s, System: 3.730 s]
  Range (min … max):    7.591 s …  7.987 s    10 runs
```
