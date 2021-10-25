From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 25 Oct 2021 15:03:27 +0000
Message-ID: <119110.c951019778@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-951019778
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If one of the maintainers has the bandwidth, it would be good to test building peertube with the next staging-next #141684 just to verify that something there is not breaking it. (if you need information on how to do this, let me know).

Can reproduce... Will try to investigate.

 wait I got the following - wasn't there something about this with Rust? (I think I saw what I mean on the rust repo and not here)
```
Error: write EPIPE
peertube>     at afterWriteDispatched (node:internal/stream_base_commons:164:15)
peertube>     at writeGeneric (node:internal/stream_base_commons:155:3)
peertube>     at Socket._writeGeneric (node:net:795:11)
peertube>     at Socket._write (node:net:807:8)
peertube>     at writeOrBuffer (node:internal/streams/writable:389:12)
peertube>     at _write (node:internal/streams/writable:330:10)
peertube>     at Socket.Writable.write (node:internal/streams/writable:334:10)
peertube>     at Object.writeToStdin (/build/source/client/node_modules/esbuild/lib/main.js:1723:19)
peertube>     at sendRequest (/build/source/client/node_modules/esbuild/lib/main.js:617:14)
peertube>     at start (/build/source/client/node_modules/esbuild/lib/main.js:1252:9)
peertube>     at Object.transform2 [as transform] (/build/source/client/node_modules/esbuild/lib/main.js:1302:5)
peertube>     at /build/source/client/node_modules/esbuild/lib/main.js:1779:55
peertube>     at new Promise (<anonymous>)
peertube>     at Object.transform (/build/source/client/node_modules/esbuild/lib/main.js:1779:14)
peertube>     at Object.transform (/build/source/client/node_modules/esbuild/lib/main.js:1631:62)
peertube>     at minify (/build/source/client/node_modules/@angular-devkit/build-angular/src/webpack/configs/styles.js:276:58)
peertube> Emitted 'error' event on Socket instance at:
peertube>     at emitErrorNT (node:internal/streams/destroy:157:8)
peertube>     at emitErrorCloseNT (node:internal/streams/destroy:122:3)
peertube>     at processTicksAndRejections (node:internal/process/task_queues:83:21)
peertube>     at runNextTicks (node:internal/process/task_queues:65:3)
peertube>     at processImmediate (node:internal/timers:437:9) {
peertube>   errno: -32,
peertube>   code: 'EPIPE',
peertube>   syscall: 'write'
```
