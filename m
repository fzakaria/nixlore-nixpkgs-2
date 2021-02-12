From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Fri, 12 Feb 2021 23:18:05 +0000
Message-ID: <112928.c778508138@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-778508138
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the following benchmark:
https://gist.github.com/baloo/45cebcaa2057d1cbb8a875338ce4ecf3

Trying to compare build performance before/after this change, I get the following results:
```
==================
building: bc
==== baseline ====
/nix/store/dczxyx8skghfmkjd5ilmq7gcx4bbwzfz-bc-1.07.1.drv
0.01user 0.01system 0:11.62elapsed 0%CPU (0avgtext+0avgdata 21188maxresident)k
0inputs+0outputs (0major+1334minor)pagefaults 0swaps
==== target ====
/nix/store/9a6w14gwmv7rdk3cyv9kg72wb0w9qxpw-bc-bench-target-1.07.1.drv
0.01user 0.00system 0:12.31elapsed 0%CPU (0avgtext+0avgdata 21020maxresident)k
0inputs+0outputs (0major+1334minor)pagefaults 0swaps

==================
building: zsh
==== baseline ====
/nix/store/lyxm5b7bk2ijlfijy74y2mpvn2bwvv2x-zsh-bench-baseline-5.8.drv
0.02user 0.02system 1:05.51elapsed 0%CPU (0avgtext+0avgdata 21144maxresident)k
0inputs+0outputs (0major+1331minor)pagefaults 0swaps
==== target ====
/nix/store/3dpvmgx0l2p3bjv468k9vaqi20w55awn-zsh-bench-target-5.8.drv
0.02user 0.02system 1:10.77elapsed 0%CPU (0avgtext+0avgdata 21148maxresident)k
0inputs+0outputs (0major+1333minor)pagefaults 0swaps

==================
building: linux_5_10
==== baseline ====
/nix/store/h3bv595jk0912ji7mifyi0wk9shhiw4d-linux_5_10-bench-baseline-5.10.15.drv
0.60user 0.51system 17:08.15elapsed 0%CPU (0avgtext+0avgdata 21096maxresident)k
0inputs+0outputs (0major+1331minor)pagefaults 0swaps
==== target ====
/nix/store/xqldn8pwps75wrjwb56bd2ydwjcb8qfy-linux_5_10-bench-target-5.10.15.drv
0.61user 0.50system 19:16.01elapsed 0%CPU (0avgtext+0avgdata 21248maxresident)k
0inputs+0outputs (0major+1334minor)pagefaults 0swaps

==================
building: ceph
==== baseline ====
/nix/store/610sml58pp6m3lqk4ymzckzixj8ks2sz-ceph-bench-baseline-15.2.8.drv
0.08user 0.05system 23:32.81elapsed 0%CPU (0avgtext+0avgdata 21232maxresident)k
0inputs+0outputs (0major+1340minor)pagefaults 0swaps
==== target ====
/nix/store/s7hc4h7dpcqhx9m8jpm52sv6xx4fikjp-ceph-bench-target-15.2.8.drv
0.08user 0.05system 25:44.84elapsed 0%CPU (0avgtext+0avgdata 21296maxresident)k
72inputs+0outputs (0major+1344minor)pagefaults 0swaps

```

So there is definitely a performance impact on this change. 7-12% slowdown
