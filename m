From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.31.5 -> 0.32.0
Date: Sat, 15 Jul 2023 06:43:57 +0000
Message-ID: <241349.c1636689779@nixpkgs.nixlore.dev>
In-Reply-To: <241349@nixpkgs.nixlore.dev>
References: <241349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241349#issuecomment-1636689779
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those kernels have been overriden to gcc10:

```
255-    linux_4_14_hardened = hardenedKernelFor kernels.linux_4_14 {
256:      stdenv = gcc10Stdenv;
257:      buildPackages = buildPackages // { stdenv = buildPackages.gcc10Stdenv; };
258-    };
259-    linux_4_19_hardened = hardenedKernelFor kernels.linux_4_19 {
260:      stdenv = gcc10Stdenv;
261:      buildPackages = buildPackages // { stdenv = buildPackages.gcc10Stdenv; };
262-    };
263-    linux_5_4_hardened = hardenedKernelFor kernels.linux_5_4 {
264:      stdenv = gcc10Stdenv;
265:      buildPackages = buildPackages // { stdenv = buildPackages.gcc10Stdenv; };
266-    };
```
