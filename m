From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.redis: make checkPhase pass
Date: Sun, 04 Dec 2022 12:26:53 +0000
Message-ID: <203815.c1336399838@nixpkgs.nixlore.dev>
In-Reply-To: <203815@nixpkgs.nixlore.dev>
References: <203815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203815#issuecomment-1336399838
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still fails for me, nixos x86_64 with:
> 
> ```
> *** [err]: AOF will open a temporary INCR AOF to accumulate data until the first AOFRW success when AOF is dynamically enabled in tests/integration/aof-multi-part.tcl
> Expected 'file appendonly.aof.2.base.rdb seq 2 type b' to be equal to 'file appendonly.aof.1.base.rdb seq 1 type b' (context: type source line 125 file /build/redis-7.0.5/tests/support/aofmanifest.tcl cmd {assert_equal [lindex $lines $i] [lindex $content $i]} proc ::assert_aof_manifest_content level 2)
> ```

On `master` it fails for me with

```
[exception]: Executing test client: couldn't execute "getconf": no such file or directory.
couldn't execute "getconf": no such file or directory
```

which seems to be a different error than what you are encountering . I just checked again but this test seems to succeed on my end (I'm also building on x86_64) :confused: :

```
[ok]: AOF will open a temporary INCR AOF to accumulate data until the first AOFRW success when AOF is dynamically enabled (52008 ms)
[81/82 done]: integration/aof-multi-part (133 seconds)
```

> Did you research why getconf is only required when building static?

There are 2 Redis integration tests calling `getconf`:
* https://github.com/redis/redis/blob/7.0.5/tests/integration/rdb.tcl#L242
* https://github.com/redis/redis/blob/7.0.5/tests/integration/replication.tcl#L809

When building with the `glibc` it seems we have `getconf` available https://github.com/NixOS/nixpkgs/blob/67bd709d24c9c86904a1d804ba1880fcbcf31a02/pkgs/development/libraries/glibc/default.nix#L151, that's not seem to be the case when building with `musl`.
