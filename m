From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: 2023.01 -> 2023.07
Date: Fri, 04 Aug 2023 18:39:37 +0000
Message-ID: <227947.c1666031127@nixpkgs.nixlore.dev>
In-Reply-To: <227947@nixpkgs.nixlore.dev>
References: <227947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227947#issuecomment-1666031127
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: Allwinner boards may not build as they are right now due to a change in the build tooling. As reported in https://github.com/NixOS/nixpkgs/pull/156034#issuecomment-1665623718.

EDIT: just looked at the line, it was from the previous update.

```
       > binman: Filename 'scp.bin' not found in input path (.,.,./board/sunxi,arch/arm/dts) (cwd='/build/u-boot-2023.01')
```

Solution will be to provide either an SCP binary path, or `/dev/null` via SCP

```
SCP = "/dev/null";
```

In the future *all* U-Boot builds exposed in Nixpkgs should be built successfully before building, through `pkgsCross.the-right-arch-here`.
