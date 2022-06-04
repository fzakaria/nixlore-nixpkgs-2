From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 3.3.2 -> 4.0.0
Date: Sat, 04 Jun 2022 11:31:12 +0000
Message-ID: <175752.c1146592148@nixpkgs.nixlore.dev>
In-Reply-To: <175752@nixpkgs.nixlore.dev>
References: <175752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175752#issuecomment-1146592148
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I don't know if this was already noticed but this update pulls rustc as a runtime dependency.

```
❯ git checkout 7789008341d
HEAD is now at 7789008341d Merge pull request #175752 from doronbehar/pkg/texlab
❯ nix why-depends .\#texlab^out .\#rustc^out
/nix/store/gykhzdxv6p5y0mppn2qbwf62bvvfrrkx-texlab-4.0.0
└───/nix/store/slmsxfx879zlkdcr1vmm0nlacj9dhwqv-rustc-1.61.0
(END)
❯ git checkout HEAD~1
Previous HEAD position was 7789008341d Merge pull request #175752 from doronbehar/pkg/texlab
HEAD is now at a1a9aa11f60 python310Packages.ua-parser: run tests
❯ nix why-depends .\#texlab^out .\#rustc^out
'/nix/store/083y1mp5alfzn4r63yd4j1arrrf4nzwk-texlab-3.3.2' does not depend on '/nix/store/slmsxfx879zlkdcr1vmm0nlacj9dhwqv-rustc-1.61.0'
```
