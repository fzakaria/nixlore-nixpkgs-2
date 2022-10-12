From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build `chromiumDev`
Date: Wed, 12 Oct 2022 18:03:33 +0000
Message-ID: <195631.c1276547015@nixpkgs.nixlore.dev>
In-Reply-To: <195631@nixpkgs.nixlore.dev>
References: <195631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195631#issuecomment-1276547015
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm aware of that issue and `chromiumBeta` is currently broken as well (for the same reason).

The beta and especially the dev versions regularly fail to build and are only in Nixpkgs to prepare for future stable releases (ideally they should always build fine but I'm currently the only Chromium maintainer and have far too few time to keep them green - patches are welcome of course :smile:).

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/README.md
> chromiumBeta and chromiumDev: For testing purposes only (not build on Hydra). We use these channels for testing and to fix build errors in advance so that chromium updates are trivial and can be merged fast.

It could make sense to always mark `chromiumBeta` and `chromiumDev` as broken to avoid confusion (I already considered this in the past but back then I had more time and those versions were usually fine as I was able to fix regressions much sooner).
