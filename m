From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 11.2.3 -> 11.3.4
Date: Sat, 04 Feb 2023 10:54:13 +0000
Message-ID: <214425.c1416721340@nixpkgs.nixlore.dev>
In-Reply-To: <214425@nixpkgs.nixlore.dev>
References: <214425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214425#issuecomment-1416721340
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ g-build --config webpack.prod.config.js --progress --bail --output-path=../../../webassets/teleport/app
assets by status 2.82 KiB [cached] 3 assets2mginugin
./src/boot.tsx 1.22 KiB [built] [code generated] [1 error]
WARNING in configuration
The value 'hashed' for option 'optimization.moduleIds' is deprecated. Use 'deterministic' instead.
ERROR in ./src/boot.tsx 41:2
Module parse failed: Unexpected token (41:2)
You may need an appropriate loader to handle this file type, currently no loaders are configured to process this file. See https://webpack.js.org/concepts#loaders
| 
| ReactDOM.render(
>   <Teleport history={history.original()} ctx={teleportContext} />,
|   document.getElementById('app')
| );
webpack 5.73.0 compiled with 1 error and 1 warning in 576 ms
✨  Done in 4.03s.
buildPhase completed in 51 seconds
installing
cp: cannot stat 'webassets/.': No such file or director
```
That's weird. I'm not sure why the loader wouldn't work on Darwin. I'll try to investigate, but I'll have to spin up a VM. If anyone has a real Darwin machine, and is willing to investigate, that would be great.
