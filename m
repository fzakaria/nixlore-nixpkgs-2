From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 23.0.6 -> 23.0.7
Date: Tue, 19 Jul 2022 11:49:52 +0000
Message-ID: <182067.c1188955776@nixpkgs.nixlore.dev>
In-Reply-To: <182067@nixpkgs.nixlore.dev>
References: <182067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182067#issuecomment-1188955776
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test failed.

Cannot build redis-7.0.4 on master:
```
[...]
redis> !!! WARNING The following tests failed:
redis> *** [err]: replica buffer don't induce eviction in tests/unit/maxmemory.tcl
redis> Expected 24624 > 2*1024*1024 (context: type eval line 78 cmd {assert {$slave_buf > 2*1024*1024} } proc ::test)
redis> *** [TIMEOUT]: clients state report follows.
redis> Cleanup: may take some time... OK
error: build of '/nix/store/bh3vhvsjnhq16idixwj75vfnaip5m7y8-redis-7.0.4.drv' failed: builder for '/nix/store/bh3vhvsjnhq16idixwj75vfnaip5m7y8-redis-7.0.4.drv' failed with exit code 1;
       last 10 log lines:
       >   119 seconds - integration/replication
       >   129 seconds - integration/aof-multi-part
       >   196 seconds - integration/replication-psync
       >
       > !!! WARNING The following tests failed:
       >
       > *** [err]: replica buffer don't induce eviction in tests/unit/maxmemory.tcl
       > Expected 24624 > 2*1024*1024 (context: type eval line 78 cmd {assert {$slave_buf > 2*1024*1024} } proc ::test)
       > *** [TIMEOUT]: clients state report follows.
       > Cleanup: may take some time... OK
       For full logs, run 'nix log /nix/store/bh3vhvsjnhq16idixwj75vfnaip5m7y8-redis-7.0.4.drv'.
error: builder for '/nix/store/bh3vhvsjnhq16idixwj75vfnaip5m7y8-redis-7.0.4.drv' failed with exit code 1;
       last 10 log lines:
       >   119 seconds - integration/replication
       >   129 seconds - integration/aof-multi-part
       >   196 seconds - integration/replication-psync
       >
       > !!! WARNING The following tests failed:
       >
       > *** [err]: replica buffer don't induce eviction in tests/unit/maxmemory.tcl
       > Expected 24624 > 2*1024*1024 (context: type eval line 78 cmd {assert {$slave_buf > 2*1024*1024} } proc ::test)
       > *** [TIMEOUT]: clients state report follows.
       > Cleanup: may take some time... OK
       For full logs, run 'nix log /nix/store/bh3vhvsjnhq16idixwj75vfnaip5m7y8-redis-7.0.4.drv'.
error: 1 dependencies of derivation '/nix/store/5ilmjj0mwjyzirvd64z170b8ywjhjab7-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hf642qjsrgainkgsjpkg8k008cjjvfv4-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/754l7n1yb1kmvq2nl59fk3d86pxvd9df-unit-redis.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7nz5s91dba1nyyn54jnrhmap6amlb602-nixos-system-nextcloud-22.11pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xyi4klmw8fy96avslsp4r8d85nc8c3h3-nixos-system-nextcloud-22.11pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gwbkj2x1n65ysabi4a5614p7y5xxklp3-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xgq8lhs0rv2r4hi72rw6hqwwfys9zm89-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4f4mgvfcif44gdqdmpwjy1dcag0jkh1n-nixos-test-driver-nextcloud-with-postgresql-and-redis.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h5c0cxclik0grv15j7jnyls2q4xcdc52-nixos-test-driver-nextcloud-with-postgresql-and-redis.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mrv2xsxkqqjvnvqhqs4idyh8nbpssgdd-vm-test-run-nextcloud-with-postgresql-and-redis.drv' failed to build
```
