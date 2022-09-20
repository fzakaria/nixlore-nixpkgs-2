From: "NULLx76" <NULLx76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.65.2 -> 0.66.1, pin nodejs to 16_x
Date: Tue, 20 Sep 2022 14:38:07 +0000
Message-ID: <189868.c1252453275@nixpkgs.nixlore.dev>
In-Reply-To: <189868@nixpkgs.nixlore.dev>
References: <189868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189868#issuecomment-1252453275
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build seems to still fail for me with the following error:
```
$ webpack --config webpack.config.prod.js
Error: error:0308010C:digital envelope routines::unsupported
    at new Hash (node:internal/crypto/hash:71:19)
    at Object.createHash (node:crypto:130:10)
    at module.exports (/build/source/node_modules/webpack/lib/util/createHash.js:135:53)
    at NormalModule._initBuildHash (/build/source/node_modules/webpack/lib/NormalModule.js:417:16)
    at handleParseError (/build/source/node_modules/webpack/lib/NormalModule.js:471:10)
    at /build/source/node_modules/webpack/lib/NormalModule.js:503:5
    at /build/source/node_modules/webpack/lib/NormalModule.js:358:12
    at /build/source/node_modules/loader-runner/lib/LoaderRunner.js:373:3
    at iterateNormalLoaders (/build/source/node_modules/loader-runner/lib/LoaderRunner.js:214:10)
    at iterateNormalLoaders (/build/source/node_modules/loader-runner/lib/LoaderRunner.js:221:10)
    at /build/source/node_modules/loader-runner/lib/LoaderRunner.js:236:3
    at runSyncOrAsync (/build/source/node_modules/loader-runner/lib/LoaderRunner.js:130:11)
    at iterateNormalLoaders (/build/source/node_modules/loader-runner/lib/LoaderRunner.js:232:2)
    at Array.<anonymous> (/build/source/node_modules/loader-runner/lib/LoaderRunner.js:205:4)
    at Storage.finished (/build/source/node_modules/enhanced-resolve/lib/CachedInputFileSystem.js:55:16)
    at /build/source/node_modules/enhanced-resolve/lib/CachedInputFileSystem.js:91:9
    at /build/source/node_modules/graceful-fs/graceful-fs.js:123:16
    at FSReqCallback.readFileAfterClose [as oncomplete] (node:internal/fs/read_file_context:68:3)
node:internal/crypto/hash:71
  this[kHandle] = new _Hash(algorithm, xofLen);
                  ^

Error: error:0308010C:digital envelope routines::unsupported
    at new Hash (node:internal/crypto/hash:71:19)
    at Object.createHash (node:crypto:130:10)
    at module.exports (/build/source/node_modules/webpack/lib/util/createHash.js:135:53)
    at NormalModule._initBuildHash (/build/source/node_modules/webpack/lib/NormalModule.js:417:16)
    at /build/source/node_modules/webpack/lib/NormalModule.js:452:10
    at /build/source/node_modules/webpack/lib/NormalModule.js:323:13
    at /build/source/node_modules/loader-runner/lib/LoaderRunner.js:367:11
    at /build/source/node_modules/loader-runner/lib/LoaderRunner.js:233:18
    at context.callback (/build/source/node_modules/loader-runner/lib/LoaderRunner.js:111:13)
    at /build/source/node_modules/babel-loader/lib/index.js:59:103 {
  opensslErrorStack: [ 'error:03000086:digital envelope routines::initialization error' ],
  library: 'digital envelope routines',
  reason: 'unsupported',
  code: 'ERR_OSSL_EVP_UNSUPPORTED'
}
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
```
which seems to be this error: https://github.com/webpack/webpack/issues/14532, it seems the peertube package ran into a similar issue: https://github.com/NixOS/nixpkgs/pull/191494 so adding `NODE_OPTIONS=--openssl-legacy-provider` should fix it I think?
