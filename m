From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps: git fetch not working on specific lockfile
Date: Wed, 19 Jan 2022 22:43:19 +0000
Message-ID: <144200.c1016939327@nixpkgs.nixlore.dev>
In-Reply-To: <144200@nixpkgs.nixlore.dev>
References: <144200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144200#issuecomment-1016939327
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get such errors too:
```
Error: hash mismatch, expected 0dfc80309beec8411e65e706461c408b0bb9b431, got bbba84135de6b052c2210e74e0cc5b2a9d359ddb
    at IncomingMessage.<anonymous> (/nix/store/vxwkpcpfxsra97qwkqvax0zcm44pdcxm-prefetch-yarn-deps/libexec/index.js:46:42)
    at IncomingMessage.emit (node:events:402:35)
    at endReadableNT (node:internal/streams/readable:1343:12)
    at processTicksAndRejections (node:internal/process/task_queues:83:21)
```
But it seems this time the problem is more general, because I get this exact hash `bbba84135de6b052c2210e74e0cc5b2a9d359ddb` for any npm packet. And googling of this hash gives...
```console
$ echo -n Found | sha1sum
bbba84135de6b052c2210e74e0cc5b2a9d359ddb  -
```
```console
$ curl "https://registry.npmmirror.com/7zip-bin/download/7zip-bin-5.1.1.tgz"
Found
```
But!
```console
$ wget -nv "https://registry.npmmirror.com/7zip-bin/download/7zip-bin-5.1.1.tgz"
2022-01-20 01:42:41 URL:https://oss.npmmirror.com/7zip-bin/-/7zip-bin-5.1.1.tgz [5054087/5054087] -> "7zip-bin-5.1.1.tgz" [1]
```
So I guess we need some HTTP headers for our fetcher. ~~Even if so, how can we add them just for fetching npm packets?~~
