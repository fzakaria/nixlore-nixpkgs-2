From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: Fix compatibility for openssl 3
Date: Sun, 25 Sep 2022 19:43:07 +0000
Message-ID: <192930.c1257265027@nixpkgs.nixlore.dev>
In-Reply-To: <192930@nixpkgs.nixlore.dev>
References: <192930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192930#issuecomment-1257265027
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this option, a build error occurs:
```
Compiling...
Compilation failed:
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
Browserslist: caniuse-lite is outdated. Please run:
npx browserslist@latest --update-db
Why you should do it regularly:
https://github.com/browserslist/browserslist#browsers-data-updating
node:internal/crypto/hash:71
  this[kHandle] = new _Hash(algorithm, xofLen);
                  ^
Error: error:0308010C:digital envelope routines::unsupported
    at new Hash (node:internal/crypto/hash:71:19)
    at Object.createHash (node:crypto:133:10)
    at module.exports (/build/mastodon-patched/node_modules/webpack/lib/util/createHash.js:135:53)
    at ConcatenatedModule._createIdentifier (/build/mastodon-patched/node_modules/webpack/lib/optimize/ConcatenatedModule.js:563:16)
    at new ConcatenatedModule (/build/mastodon-patched/node_modules/webpack/lib/optimize/ConcatenatedModule.js:445:27)
    at /build/mastodon-patched/node_modules/webpack/lib/optimize/ModuleConcatenationPlugin.js:250:26
    at SyncBailHook.eval [as call] (eval at create (/build/mastodon-patched/node_modules/tapable/lib/HookCodeFactory.js:19:10), <anonymous>:7:16)
    at SyncBailHook.lazyCompileHook (/build/mastodon-patched/node_modules/tapable/lib/Hook.js:154:20)
    at /build/mastodon-patched/node_modules/webpack/lib/Compilation.js:1351:37
    at AsyncSeriesHook.eval [as callAsync] (eval at create (/build/mastodon-patched/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:6:1)
    at AsyncSeriesHook.lazyCompileHook (/build/mastodon-patched/node_modules/tapable/lib/Hook.js:154:20)
    at Compilation.seal (/build/mastodon-patched/node_modules/webpack/lib/Compilation.js:1342:27)
    at /build/mastodon-patched/node_modules/webpack/lib/Compiler.js:675:18
    at /build/mastodon-patched/node_modules/webpack/lib/Compilation.js:1261:4
    at AsyncSeriesHook.eval [as callAsync] (eval at create (/build/mastodon-patched/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:24:1)
    at AsyncSeriesHook.lazyCompileHook (/build/mastodon-patched/node_modules/tapable/lib/Hook.js:154:20)
    at Compilation.finish (/build/mastodon-patched/node_modules/webpack/lib/Compilation.js:1253:28)
    at /build/mastodon-patched/node_modules/webpack/lib/Compiler.js:672:17
    at eval (eval at create (/build/mastodon-patched/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:11:1)
    at /build/mastodon-patched/node_modules/webpack/lib/Compilation.js:1185:12
    at /build/mastodon-patched/node_modules/webpack/lib/Compilation.js:1097:9
    at process.processTicksAndRejections (node:internal/process/task_queues:77:11) {
  opensslErrorStack: [ 'error:03000086:digital envelope routines::initialization error' ],
  library: 'digital envelope routines',
  reason: 'unsupported',
  code: 'ERR_OSSL_EVP_UNSUPPORTED'
}
Node.js v18.9.0
```
Read more here - https://github.com/webpack/webpack/issues/14532
