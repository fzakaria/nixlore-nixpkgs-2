From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should accept $TMP and not just /tmp
Date: Mon, 07 Sep 2020 17:31:15 +0000
Message-ID: <93560.c688448790@nixpkgs.nixlore.dev>
In-Reply-To: <93560@nixpkgs.nixlore.dev>
References: <93560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93560#issuecomment-688448790
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add to what @vcunat said WRT. Darwin failure in case it helps (and before I forget). The failure was happening during [`cmake`](https://hydra.nixos.org/build/126491301) build, I added some simple debugging to the `cc-wrapper` which produced the following:

```
SKIPPING BAD PATH -I/tmp/nix-build-cmake-boot-3.18.2.drv-0/cmake-3.18.2/Utilities/cmzlib
NIX_BUILD_TOP: /private/tmp/nix-build-cmake-boot-3.18.2.drv-0
TMP: /private/tmp/nix-build-cmake-boot-3.18.2.drv-0
SKIPPING BAD PATH -I/tmp/nix-build-cmake-boot-3.18.2.drv-0/cmake-3.18.2/Utilities/cmzlib/..
NIX_BUILD_TOP: /private/tmp/nix-build-cmake-boot-3.18.2.drv-0                                                                                      
TMP: /private/tmp/nix-build-cmake-boot-3.18.2.drv-0                                                                                                
SKIPPING BAD PATH -I/tmp/nix-build-cmake-boot-3.18.2.drv-0/cmake-3.18.2/Source
NIX_BUILD_TOP: /private/tmp/nix-build-cmake-boot-3.18.2.drv-0
TMP: /private/tmp/nix-build-cmake-boot-3.18.2.drv-0
SKIPPING BAD PATH -I/tmp/nix-build-cmake-boot-3.18.2.drv-0/cmake-3.18.2/Source/kwsys
NIX_BUILD_TOP: /private/tmp/nix-build-cmake-boot-3.18.2.drv-0
TMP: /private/tmp/nix-build-cmake-boot-3.18.2.drv-0
```

As I understand it `$TMP` (and other temp-related variables) are set to `/private/tmp` whereas `cmake` somehow generates the `-I` flags pointing to `/tmp`. However on Darwin the latter is simply a symlink to `/private/tmp` so the string (prefix?) comparison rejects them even though technically they should be allowed, and `cmake` build can't find some of its headers.

(As a side note it would perhaps be nice if there was some sort of indication a path was filtered out in this way).
