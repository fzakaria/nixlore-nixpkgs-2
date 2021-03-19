From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Fri, 19 Mar 2021 19:23:40 +0000
Message-ID: <116953.c803058408@nixpkgs.nixlore.dev>
In-Reply-To: <116953@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#issuecomment-803058408
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116953` at bf0dbb41 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- haxe <https://gist.github.com/4da64c2c971f41b016b9163cec8f031c> (haxe_4_2)
- hxcpp <https://gist.github.com/10a29f9d55082e72ed052d8ac526b3d7> (haxePackages.hxcpp)
- haxePackages.hxcs <https://gist.github.com/2c173188bc3082e760c0bf5bfee123c3>
- haxePackages.hxjava <https://gist.github.com/4214d0f62b36a8632bbf0bc4832e0ed7>
- haxePackages.hxnodejs_4 <https://gist.github.com/370e27b62b24026eb35d982ca3f16434>
- haxe_3_2 <https://gist.github.com/a9a2cf79142b40cc7d61bf3e1c7f7d30>
- haxe_3_4 <https://gist.github.com/39b239117a608f2a911c61398ddd049d>
- haxe_4_0 <https://gist.github.com/31e32f669ab3b460970dee5194730ef6>
- haxe_4_1 <https://gist.github.com/9817bf6ff87823157d7cd89c0021c89d>
- neko <https://gist.github.com/0cdf91bc25774ee6ce495996ae4e8e78>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/haxe/default.nix:51:7:
```
   |
51 |       installPhase = ''
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/haxe/default.nix:107:9:
```
    |
107 |         license = with licenses; [ gpl2 bsd2 /*?*/ ];  # -> docs/license.txt
    |         ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/neko/default.nix:36:5:
```
   |
36 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 116953` at bf0dbb41 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- haxe_3_2
- haxe_3_4

  8 packages built successfully:

- haxe <https://gist.github.com/ee0a5ec75f6ea7e6a0231286c0564d69> (haxe_4_2)
- hxcpp <https://gist.github.com/9489f9df2c0df2ad4434647d3097ed20> (haxePackages.hxcpp)
- haxePackages.hxcs <https://gist.github.com/099f72b139e4ab71b64c51b333e9e717>
- haxePackages.hxjava <https://gist.github.com/e6e4382a3b3485d556aba91d66f77d83>
- haxePackages.hxnodejs_4 <https://gist.github.com/5d473b22be2a2bc6fd6df01b3976f9b1>
- haxe_4_0 <https://gist.github.com/69736364151aa1dcb57e87f0f2b1eb62>
- haxe_4_1 <https://gist.github.com/e09991a7287a1cbcaf13e52426fe69f0>
- neko <https://gist.github.com/fa1b0da23cc078ed4543bb8cf30a5d50>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/haxe/default.nix:51:7:
```
   |
51 |       installPhase = ''
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/haxe/default.nix:107:9:
```
    |
107 |         license = with licenses; [ gpl2 bsd2 /*?*/ ];  # -> docs/license.txt
    |         ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/neko/default.nix:36:5:
```
   |
36 |     license = licenses.lgpl21;
   |     ^
```
