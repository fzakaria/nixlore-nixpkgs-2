From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: 0.28.0 -> 0.29.0
Date: Mon, 26 Sep 2022 20:52:51 +0000
Message-ID: <193045.c1258620259@nixpkgs.nixlore.dev>
In-Reply-To: <193045@nixpkgs.nixlore.dev>
References: <193045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193045#issuecomment-1258620259
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure repeated on Ofborg. I was unable to reproduce it locally:

`test cache::test::return_none_if_different_transform_was_used ... ok`

I don't see why `dontUseCargoParallelTests` would fix this - the file path includes the individual test.

The second line here causes the error:
```
drop(cache); // unlock the db so we can open another cache
let cache = HashCache::open(&cache_path, Some("transform"), HashFn::Metro).unwrap();
```
I don't know Rust very well. Is this a race in the test itself? The author's HashCache does not implement `drop` which means Rust automatically calls the destructors of all contained fields, including `typed_sled::Tree<Key, CachedFileInfo>`. I assume somewhere it releases the lock. Is part of that operation async? Or maybe Ofborg uses something like unsafe NFS mounts for performance and such file locks are unreliable?
