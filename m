From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squoosh-cli: use buildNpmPackage
Date: Wed, 23 Aug 2023 14:41:27 +0000
Message-ID: <249793.c1690091956@nixpkgs.nixlore.dev>
In-Reply-To: <249793@nixpkgs.nixlore.dev>
References: <249793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249793#issuecomment-1690091956
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine, but fails to run as reported in this issue https://github.com/GoogleChromeLabs/squoosh/issues/1033:

```sh
$ squoosh-cli 0dj3re84aac51.png
node:internal/deps/undici/undici:11576
    Error.captureStackTrace(err, this);
          ^

TypeError: Failed to parse URL from /nix/store/32nf11s4z82q0bzpdv34gxh579fqr4i7-squoosh-cli-0.7.3/lib/node_modules/@squoosh/cli/node_modules/@squoosh/lib/build/imagequant_node-a4aafbae.wasm
    at Object.fetch (node:internal/deps/undici/undici:11576:11) {
  [cause]: TypeError [ERR_INVALID_URL]: Invalid URL
      at new NodeError (node:internal/errors:405:5)
      at new URL (node:internal/url:611:13)
      at new Request (node:internal/deps/undici/undici:7132:25)
      at fetch2 (node:internal/deps/undici/undici:10715:25)
      at Object.fetch (node:internal/deps/undici/undici:11574:18)
      at fetch (node:internal/process/pre_execution:229:25)
      at instantiateAsync (/nix/store/32nf11s4z82q0bzpdv34gxh579fqr4i7-squoosh-cli-0.7.3/lib/node_modules/@squoosh/cli/node_modules/@squoosh/lib/build/index.js:28:11469)
      at createWasm (/nix/store/32nf11s4z82q0bzpdv34gxh579fqr4i7-squoosh-cli-0.7.3/lib/node_modules/@squoosh/cli/node_modules/@squoosh/lib/build/index.js:28:12079)
      at /nix/store/32nf11s4z82q0bzpdv34gxh579fqr4i7-squoosh-cli-0.7.3/lib/node_modules/@squoosh/cli/node_modules/@squoosh/lib/build/index.js:28:35216
      at instantiateEmscriptenWasm (/nix/store/32nf11s4z82q0bzpdv34gxh579fqr4i7-squoosh-cli-0.7.3/lib/node_modules/@squoosh/cli/node_modules/@squoosh/lib/build/index.js:1:466) {
    input: '/nix/store/32nf11s4z82q0bzpdv34gxh579fqr4i7-squoosh-cli-0.7.3/lib/node_modules/@squoosh/cli/node_modules/@squoosh/lib/build/imagequant_node-a4aafbae.wasm',
    code: 'ERR_INVALID_URL'
  }
}

Node.js v18.17.1
```

Comments suggest this is not getting fixed any time soon, maybe this package should be marked as broken?
