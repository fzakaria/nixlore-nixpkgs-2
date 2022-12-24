From: "dnalor123" <dnalor123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.compiler.ghcjs fails to build on macOS
Date: Sat, 24 Dec 2022 07:49:03 +0000
Message-ID: <207527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207527
X-GitHub-Login: dnalor123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails on macOS (but runs fine on NixOS):

```
% nix build github:NixOS/nixpkgs/5d7d1d5f742e6bb57dd2e3d7b433fb4010c7af22#haskell.compiler.ghcjs
error: builder for '/nix/store/nh2bmjjjnw96y46mpc57ymlx9yl8vls6-http2-3.0.3.drv' failed with exit code 1;
       last 10 log lines:
       > 32 examples, 2 failures
       > Test suite spec: FAIL
       > Test suite logged to: dist/test/http2-3.0.3-spec.log
       > Test suite frame: RUNNING...
       > Test suite frame: PASS
       > Test suite logged to: dist/test/http2-3.0.3-frame.log
       > Test suite hpack: RUNNING...
       > Test suite hpack: PASS
       > Test suite logged to: dist/test/http2-3.0.3-hpack.log
       > 2 of 3 test suites (2 of 3 test cases) passed.
       For full logs, run 'nix log /nix/store/nh2bmjjjnw96y46mpc57ymlx9yl8vls6-http2-3.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/fbrv3pnhkx8mrkwmqs989qcvvlwfcivi-wai-extra-3.1.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xfr802ak4ip13hwiz17flhx6r8dfxyjj-warp-3.3.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ifaf59cbn3s393s9wxfizbaklc21yb60-ghcjs-8.10.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k94cld98lpp7r2p5sw68rihnsfpn6dxp-ghcjs-8.10.7.drv' failed to build
```

```
HTTP2.Server
  server
spec: Network.Socket.bind: resource busy (Address already in use)
    handles normal cases FAILED [1]
spec: Network.Socket.bind: resource busy (Address already in use)
    should always send the connection preface first FAILED [2]

Failures:

  test/HTTP2/ServerSpec.hs:37:9:
  1) HTTP2.Server.server handles normal cases
       uncaught exception: IOException of type InvalidArgument
       Network.Socket.shutdown: invalid argument (Socket is not connected)

  To rerun use: --match "/HTTP2.Server/server/handles normal cases/"

  test/HTTP2/ServerSpec.hs:41:9:
  2) HTTP2.Server.server should always send the connection preface first
       uncaught exception: IOException of type InvalidArgument
       Network.Socket.shutdown: invalid argument (Socket is not connected)

  To rerun use: --match "/HTTP2.Server/server/should always send the connection preface first/"

Randomized with seed 469695692

Finished in 1.0654 seconds
32 examples, 2 failures
Test suite spec: FAIL
Test suite logged to: dist/test/http2-3.0.3-spec.log
Test suite frame: RUNNING...
Test suite frame: PASS
Test suite logged to: dist/test/http2-3.0.3-frame.log
Test suite hpack: RUNNING...
Test suite hpack: PASS
Test suite logged to: dist/test/http2-3.0.3-hpack.log
2 of 3 test suites (2 of 3 test cases) passed.
```

```
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - channels(dnalor): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkg
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207527
