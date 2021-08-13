From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: 3.2.1 -> 3.7.0
Date: Fri, 13 Aug 2021 08:22:03 +0000
Message-ID: <133553.c898279139@nixpkgs.nixlore.dev>
In-Reply-To: <133553@nixpkgs.nixlore.dev>
References: <133553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133553#issuecomment-898279139
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar remember the luv nightmare ? wanna try again with this version of luqrocks ?

How can I forget :). I think we have 2 separate issues related to these updates:

1. We can't set cmake flags declarative with our current `buildLuarocksPackage` ecosystem.
2. With `luv` specifically, we have trouble not only setting cmake options, but to have both of the module and the shared library enabled.

I tried to help with (2) in https://github.com/luvit/luv/pull/459, but then we encountered the cmake flags issue, and our progress has stalled. The cmake flags issue is much more hard to tackle so I think it should not hold the update to luarocks and to luv because of it. I think we should make an effort with an ugly `substituteInPlace CMakeLists.txt` or a command in `preBuild`, or a patch, which will enable us having a single `luv` package with both the luarocks module and the shared library installed at the same time.

I tried tackling that, and I encountered:

```
Install the project...
-- Install configuration: ""
-- Installing: /nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/luv-1.41.1-0-rocks/luv/1.41.1-0/lib/luv.so
-- Installing: /nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/luv-1.41.1-0-rocks/luv/1.41.1-0/lib/libluv.so.1.41.1
-- Installing: /nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/luv-1.41.1-0-rocks/luv/1.41.1-0/lib/libluv.so.1
-- Installing: /nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/luv-1.41.1-0-rocks/luv/1.41.1-0/lib/libluv.so
-- Installing: /nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/luv-1.41.1-0-rocks/luv/1.41.1-0/lib/pkgconfig/libluv.pc
-- Installing: /nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/include/luv/luv.h
-- Installing: /nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/include/luv/util.h
-- Installing: /nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/include/luv/lhandle.h
-- Installing: /nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/include/luv/lreq.h
cp: cannot stat '/nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/luv-1.41.1-0-rocks/luv/1.41.1-0/lib/libluv.so': No such file or directory

Error: Failed copying /nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/luv-1.41.1-0-rocks/luv/1.41.1-0/lib/libluv.so to /nix/store/m67njycwi9cpgab54a72dzj6igap2iza-luajit-2.1.0-2021-06-25-luv-1.41.1-0/lib/lua/5.1/libluv.so
```

And it's the weirdest thing - `$out/luv-1.41.1-0-rocks/luv/1.41.1-0/lib/libluv.so` is installed, and afterwards a different command is trying to copy that file, and cannot find it. I think cmake is finished before that error occurs, and it's a luarocks command that fails there.

I don't know if we should contact upstream about it, if their `CMakeLists.txt` is not the source of the error.
