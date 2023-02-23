From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: fix cross-compiling on darwin
Date: Thu, 23 Feb 2023 02:45:26 +0000
Message-ID: <216450.c1441150158@nixpkgs.nixlore.dev>
In-Reply-To: <216450@nixpkgs.nixlore.dev>
References: <216450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216450#issuecomment-1441150158
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was the second commit meant to go in a different PR? I thought rocksdb worked with just the install_name_tool reference fix?

I just found out, the cross-compiled library is like this:

```
$ otool -L ./result/lib/librocksdb.7.dylib
./result/lib/librocksdb.7.dylib:
	@rpath/librocksdb.7.dylib (compatibility version 7.0.0, current version 7.9.2)
	/nix/store/13aj4w3gzw1xf0clx81nkd5jvl63fmnq-jemalloc-aarch64-apple-darwin-5.3.0/lib/libjemalloc.2.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libsnappy.1.dylib (compatibility version 1.0.0, current version 1.1.9)
...
```

there are two link path not replaced with absolute path, it doesn't happen when doing native build. I don't know where is the best place to fix this.

And the `@rpath/librocksdb.7.dylib` I can't replace it even with the `install_name_tool` command.
