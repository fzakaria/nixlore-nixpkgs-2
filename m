From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.codimd: Error: Please install sqlite3 package manually
Date: Tue, 08 Sep 2020 09:58:24 +0000
Message-ID: <97377.c688760815@nixpkgs.nixlore.dev>
In-Reply-To: <97377@nixpkgs.nixlore.dev>
References: <97377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97377#issuecomment-688760815
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging into why this does not work anymore and it seems that this probably did not work for a long time without anyone noticing (including me), even though this should have been caught by the test.

The node module `sqlite3` is built with `node-pre-gyp` using `node_napi_label = v72`, but on startup I could see that node looks for the `sqlite3` module with `v64`. Also according to [npm-sqlite3 upstream](https://github.com/mapbox/node-sqlite3/blob/master/README.md#supported-platforms) node version 10 does not seem to be officially supported by `sqlite3`.

Adding.. 
```bash
pushd lib/binding
ln -vs node* node-v64-linux-x64
popd
```
..directly after calling `npm install` for `sqlite3` does work, but I am pretty sure that this hack could have weird consequences during runtime :)

Building codimd with node version 12, which is officially supported by sqlite3, is probably our best option here and I just successfully ran the test with it. I'll open a PR with the update later this evening.


/cc @Ma27
