From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage fails to build piston
Date: Mon, 22 Apr 2024 09:04:15 +0000
Message-ID: <245849.c2068872205@nixpkgs.nixlore.dev>
In-Reply-To: <245849@nixpkgs.nixlore.dev>
References: <245849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245849#issuecomment-2068872205
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight your code here used to build right?
I don't plan to package it anymore, but seems like something has been changed so the code does not build anymore.
```
this derivation will be built:
  /nix/store/i5xm1j3p2jy35fwvj4wvdng7hcaihm5k-piston-api-unstable-2023-08-08.drv
building '/nix/store/i5xm1j3p2jy35fwvj4wvdng7hcaihm5k-piston-api-unstable-2023-08-08.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/p6h1qmfsh35z7cjrbip2imicnl4i0j8x-source
source root is source/api
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/api/package-lock.json and /nix/store/0al8falb2ypppjylpxnpswcyzlbm7s8k-piston-api-unstable-2023-08-08-npm-deps/package-lock.json
Making cache writable
Installing dependencies
npm ERR! code 1
npm ERR! command failed
npm ERR! command bash -c $prefetchNpmDeps --fixup-lockfile package-lock.json
npm ERR! Error: No such file or directory (os error 2)

npm ERR! A complete log of this run can be found in: /build/cache/_logs/2024-04-22T09_02_22_608Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`

error: builder for '/nix/store/i5xm1j3p2jy35fwvj4wvdng7hcaihm5k-piston-api-unstable-2023-08-08.drv' failed with exit code 1;
       last 10 log lines:
       > 
       > npm ERR! A complete log of this run can be found in: /build/cache/_logs/2024-04-22T09_02_22_608Z-debug-0.log
       > 
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
       For full logs, run 'nix log /nix/store/i5xm1j3p2jy35fwvj4wvdng7hcaihm5k-piston-api-unstable-2023-08-08.drv'.
```
