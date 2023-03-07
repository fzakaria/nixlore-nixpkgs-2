From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teleport: 11.3.4 -> 12.0.2, reintroduce teleport_11
Date: Tue, 07 Mar 2023 06:10:15 +0000
Message-ID: <217852.c1457600821@nixpkgs.nixlore.dev>
In-Reply-To: <217852@nixpkgs.nixlore.dev>
References: <217852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217852#issuecomment-1457600821
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinas this package fails to compile on darwin, it looks like the issue mentioned here: https://github.com/NixOS/nixpkgs/pull/214425#issuecomment-1416721340

Here's my build output:
```yarn run v1.22.19
$ yarn workspace @gravitational/teleport build --output-path=../../../webassets/teleport/app
$ g-build --config webpack.prod.config.js --progress --bail --output-path=../../../webassets/teleport/app
assets by status 3.92 KiB [cached] 4 assets2mginugin
Entrypoint app = runtime~app.d96ed60b58b56df22960.js app.33babda0435fe6278445.js
runtime modules 2.5 KiB 3 modules
./src/boot.tsx 1.22 KiB [built] [code generated] [1 error]

ERROR in ./src/boot.tsx 41:2
Module parse failed: Unexpected token (41:2)
You may need an appropriate loader to handle this file type, currently no loaders are configured to process this file. See https://webpack.js.org/concepts#loaders
|
| ReactDOM.render(
>   <Teleport history={history.original()} ctx={teleportContext} />,
|   document.getElementById('app')
| );

webpack 5.73.0 compiled with 1 error in 2552 ms
✨  Done in 26.90s.
buildPhase completed in 9 minutes 18 seconds
installing
cp: cannot stat 'webassets/.': No such file or directory
error: builder for '/nix/store/q1pp1875j0gcjcgsri45ksplg5ll8srx-teleport-webassets-12.0.2.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/qhiav5bc3crjra9b8a0vvnlnsi09d3mn-teleport-12.0.2.drv' failed to build
error: program '/nix/store/45ws0jiwkilqcg6mwnpp5rz5danvm0ll-nix-2.11.0/bin/nix-shell' failed with exit code 100
```
