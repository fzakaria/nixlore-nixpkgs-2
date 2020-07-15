From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging grpc-tools from grpc-node
Date: Wed, 15 Jul 2020 11:48:17 +0000
Message-ID: <93173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93173
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The https://github.com/grpc/grpc-node repository has a number of GRPC related packages usable in the Node ecosystem.

In particular the https://github.com/grpc/grpc-node/tree/master/packages/grpc-tools tries to bring `grpc_tools_node_protoc` and `grpc_tools_node_protoc_plugin` for generating JS code from protobuf spec.

However it's using C++ code inside, and it's not really built by the `node-pre-gyp`. It only uses that `node-pre-gyp` to download a precompiled binary hosted on node-precompiled-binaries.grpc.io.

So this package doesn't work just be overriding from `node2nix` output.
```
{ pkgs ? import <nixpkgs> {} }:

let p = import ./nix/default.nix { pkgs = pkgs; };
in p.package.override (oldAttrs: {
  buildInputs = oldAttrs.buildInputs ++ [ pkgs.nodePackages.node-pre-gyp ];
})
```
The above does not work, with `nix-build`, and just produces:
```
> node-pre-gyp install

node-pre-gyp WARN Using needle for node-pre-gyp https download
node-pre-gyp ERR! install error
node-pre-gyp ERR! stack Error: getaddrinfo ENOTFOUND node-precompiled-binaries.grpc.io
node-pre-gyp ERR! stack     at GetAddrInfoReqWrap.onlookup [as oncomplete] (dns.js:60:26)
node-pre-gyp ERR! System Linux 4.19.128
node-pre-gyp ERR! command "/nix/store/rcxlrj41836ps5iqv3jikqn6h7msbjpw-nodejs-12.15.0/bin/node" "/nix/store/hzw29a3cf0ync2mn4jbwd1x5sfpqdiwi-node_grpc-tools-1.9.0/lib/node_modules/grpc-tools/node_modules/.bin/node-pre-gyp" "install"
node-pre-gyp ERR! cwd /nix/store/hzw29a3cf0ync2mn4jbwd1x5sfpqdiwi-node_grpc-tools-1.9.0/lib/node_modules/grpc-tools
node-pre-gyp ERR! node -v v12.15.0
node-pre-gyp ERR! node-pre-gyp -v v0.15.0
node-pre-gyp ERR! not ok
getaddrinfo ENOTFOUND node-precompiled-binaries.grpc.io
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! grpc-tools@1.9.0 install: `node-pre-gyp install`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the grpc-tools@1.9.0 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2020-07-15T11_46_32_675Z-debug.log

builder for '/nix/store/avrmmjcpa2yybrdv77n5w95q86dvsvjz-node_grpc-tools-1.9.0.drv' failed with exit code 1
error: build of '/nix/store/avrmmjcpa2yybrdv77n5w95q86dvsvjz-node_grpc-tools-1.9.0.drv' failed
```
So we need some help packaging the C++ in Nix.

**Metadata**

* homepage URL: https://github.com/grpc/grpc-node/tree/master/packages/grpc-tools
* source URL: https://github.com/grpc/grpc-node/tree/master/packages/grpc-tools
* license: APL2
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93173
