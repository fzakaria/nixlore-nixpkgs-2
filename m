From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRockPro64: Fix boot hanging
Date: Fri, 04 Jun 2021 21:10:18 +0000
Message-ID: <125730.c854999274@nixpkgs.nixlore.dev>
In-Reply-To: <125730@nixpkgs.nixlore.dev>
References: <125730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125730#issuecomment-854999274
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125730` at 43a20910 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ubootRockPro64 <https://gist.github.com/60775ea5222e82f79ee01d128d58732b>

  4 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/misc/uboot/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/uboot/default.nix:102:7:
```
    |
102 |       license = licenses.gpl2;
    |       ^
```
- warning: unused-argument

Unused argument: `extraConfig`.
Near pkgs/misc/uboot/default.nix:32:5:
```
   |
32 |   , extraConfig ? ""
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/uboot/default.nix:44:7:
```
   |
44 |       ./0001-configs-rpi-allow-for-bigger-kernels.patch
   |       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
