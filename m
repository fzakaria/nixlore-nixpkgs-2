From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Fri, 08 Oct 2021 16:41:29 +0000
Message-ID: <112046.c938821357@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-938821357
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I have been trying to use the methods you mentioned, and I kind of figured out how to solve that GitHub dependency issue mentioned before (had to download it through `fetchurl`), but now I got into an issue where I don't get any specifics of what to do, unfortunately:

```
> nix-build -A vdhcoapp
this derivation will be built:
  /nix/store/1ncp3bgbd7w9qnapijqg11a0ri7wmchp-vdhcoapp.drv
building '/nix/store/1ncp3bgbd7w9qnapijqg11a0ri7wmchp-vdhcoapp.drv'...
unpacking sources
unpacking source archive /nix/store/80qnpn5hrh4qplc56931inanazzzr4j9-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
'./node_modules' -> '/nix/store/r7pjx0rp588zz0jsyg258mglkdh075fj-node-dependencies-vdhcoapp-1.6.3/lib/node_modules
'
/build/tmp.sijegqdBuT/.pkg-cache
[16:40:30] Using gulpfile /build/source/gulpfile.js
[16:40:30] Starting 'build-linux-64'...
> pkg@4.5.1
> Warning Cannot include file %1 into executable.
  The file must be distributed with executable as %2.
  %1: node_modules/opn/xdg-open
  %2: path-to-executable/xdg-open
[16:40:40] 'build-linux-64' errored after 10 s
[16:40:40] Error: write EPIPE
    at afterWriteDispatched (internal/stream_base_commons.js:156:25)
    at writeGeneric (internal/stream_base_commons.js:147:3)
    at Socket._writeGeneric (net.js:787:11)
    at Socket._write (net.js:799:8)
    at writeOrBuffer (internal/streams/writable.js:358:12)
    at Socket.Writable.write (internal/streams/writable.js:303:10)
    at fabricate (/nix/store/r7pjx0rp588zz0jsyg258mglkdh075fj-node-dependencies-vdhcoapp-1.6.3/lib/node_modules/pk
g/lib-es5/fabricator.js:134:15)
    at fabricateTwice (/nix/store/r7pjx0rp588zz0jsyg258mglkdh075fj-node-dependencies-vdhcoapp-1.6.3/lib/node_modul
es/pkg/lib-es5/fabricator.js:143:3)
    at MultiStream._queue (/nix/store/r7pjx0rp588zz0jsyg258mglkdh075fj-node-dependencies-vdhcoapp-1.6.3/lib/node_m
odules/pkg/lib-es5/producer.js:263:53)
    at MultiStream._next (/nix/store/r7pjx0rp588zz0jsyg258mglkdh075fj-node-dependencies-vdhcoapp-1.6.3/lib/node_mo
dules/multistream/index.js:73:10)
```
