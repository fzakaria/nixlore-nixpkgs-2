From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2022.10 -> 2023.01
Date: Fri, 04 Aug 2023 18:46:25 +0000
Message-ID: <218816.c1666037453@nixpkgs.nixlore.dev>
In-Reply-To: <218816@nixpkgs.nixlore.dev>
References: <218816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218816#issuecomment-1666037453
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: Allwinner boards may not build as they are right now due to a change in the build tooling. As reported in https://github.com/NixOS/nixpkgs/pull/156034#issuecomment-1665623718.

```
       > binman: Filename 'scp.bin' not found in input path (.,.,./board/sunxi,arch/arm/dts) (cwd='/build/u-boot-2023.01')
```

Solution will be to provide either an SCP binary path, or `/dev/null` via SCP

```
SCP = "/dev/null";
```

In the future *all* U-Boot builds exposed in Nixpkgs should be built successfully before building, through `pkgsCross.the-right-arch-here`.
