From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-slack: 1.4.0 -> 1.6.1
Date: Mon, 12 Oct 2020 11:39:27 +0000
Message-ID: <97598.c707067316@nixpkgs.nixlore.dev>
In-Reply-To: <97598@nixpkgs.nixlore.dev>
References: <97598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97598#issuecomment-707067316
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was seems to have fallen though the cracks and never merged.

@kampka I tried updating this to 1.6.0, however I get the following error which I can not reproduce outside of `nix-build`

```
npm ERR! Maximum call stack size exceeded loadAllDepsIntoIdealTrK

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2020-10-12T11_34_10_088Z-debug.log

builder for '/nix/store/ppysc1ddp3gzk96k05md2w54bm9p6kx5-node_matrix-appservice-slack-1.6.0.drv' failed with exit code 1
error: build of '/nix/store/ppysc1ddp3gzk96k05md2w54bm9p6kx5-node_matrix-appservice-slack-1.6.0.drv' failed
```

If I try `nix-shell --pure default.nix -A matrix-appservice-slack` I get a completely different error when running `genericBuild`
```
npm ERR! code ENOTCACHED
npm ERR! request to https://registry.npmjs.org/@types%2fjson-schema failed: cache mode is 'only-if-cached' but no cached response available.

npm ERR! A complete log of this run can be found in:
npm ERR!     /tmp/.npm/_logs/2020-10-12T11_36_08_165Z-debug.log
```

However if I run `npm install && npm build` it all works. I cannot figure out where and why the build process is failing.
