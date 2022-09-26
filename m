From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: 0.28.0 -> 0.29.0
Date: Mon, 26 Sep 2022 17:50:35 +0000
Message-ID: <193045.c1258401642@nixpkgs.nixlore.dev>
In-Reply-To: <193045@nixpkgs.nixlore.dev>
References: <193045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193045#issuecomment-1258401642
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full error:
```
thread 'cache::test::return_none_if_different_transform_was_used' panicked at 'called `Result::unwrap()` on an `Err` value: Error { message: "Failed to open hash database at /build/source/target/test/cache/return_none_if_different_transform_was_used/cache: IO error: could not acquire lock on \"/build/source/target/test/cache/return_none_if_different_transform_was_used/cache/db\": Os { code: 11, kind: WouldBlock, message: \"Resource temporarily unavailable\" }" }', src/cache.rs:269:92
```

Could be a temporary resource error, or it could be because that line of code changed in this version.

`let cache = HashCache::open(&cache_path, Some("transform"), HashFn::Metro).unwrap();`

@ofborg eval
