From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wine-wayland: added derivation for building the experimental Wayland driver for Wine
Date: Sat, 08 Jan 2022 01:12:17 +0000
Message-ID: <153932.c1007853314@nixpkgs.nixlore.dev>
In-Reply-To: <153932@nixpkgs.nixlore.dev>
References: <153932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153932#issuecomment-1007853314
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue encountered seems to be related to the `wineWow` builds. Namely, the build fails with the following errors:

```
error: builder for '/nix/store/ax5iacw1xxarpadf3zrhy5wmi38xd480-wine-wow-7.0-rc2-wayland.drv' failed with exit code 1;
       last 10 log lines:
       > creating Makefile rules... done
       > configure: creating ./config.status
       > config.status: creating include/config.h
       > config.status: linking /build/source/tools/winewrapper to wine
       > config.status: linking /build/source/tools/winewrapper to wine64
       > config.status: executing include/stamp-h commands
       > config.status: executing tools/makedep commands
       > config.status: executing Makefile commands
       > makedep: error: open /stable/viewporter/viewporter.xml : No such file or directory
       > config.status: error: could not create Makefile
       For full logs, run 'nix log /nix/store/ax5iacw1xxarpadf3zrhy5wmi38xd480-wine-wow-7.0-rc2-wayland.drv'.
```

From what I could gather, `viewporter.xml` is provided by the `wayland-protocols` package, which is included as a `buildInput` for all appropriate architectures. Note that this error does not occur on neither `wine` nor `wine64` builds. My assumption thus far is that this is caused by the need to link both architectures for the `wineWow` build, but I have not been able to figure out how to solve this issue.
