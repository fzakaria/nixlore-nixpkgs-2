From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Intel OneVPL-intel-gpu
Date: Wed, 06 Sep 2023 08:40:53 +0000
Message-ID: <249596.c1707919372@nixpkgs.nixlore.dev>
In-Reply-To: <249596@nixpkgs.nixlore.dev>
References: <249596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249596#issuecomment-1707919372
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With regards to the migration path. I think Intel's solution is to keep `intel-media-sdk` around on the system, but make it dispatch to `oneVPL` at runtime on Alder Lake+. Quoting the `intel-media-sdk` readme:
> 
> > Pay attention that Intel® Media SDK has forward compatibility with new VPL runtime (libmfx-gen.so.1.2) in the scope of API features supported by both 1.x and 2.x API series. As such, if application is built against Intel® Media SDK, it still can work on new platforms. For that purpose Media SDK Dispatcher loads either Media SDK Legacy Runtime (libmfxhw64.so.1) or VPL Runtime (libmfx-gen.so.1.2) depending on the underlying platform. See support matrix below.
> 
> Then existing applications can just be compiled against `intel-media-sdk`, but they will use `oneVPL` under the hood on newer systems.
> 
> That would provide us with an easy path forward for the time being as well, I think. At least, that should buy us some time for the community to come to a consensus on how to move forward.

I checked the `intel-media-sdk` code. The MSDK uses the `-DMFX_MODULES_DIR` CMake option to determine the directory in which the `libmfxhw64.so` and `libmfx-gen.so` are searched for. This directory is both the search and install directory for the `libmfxhw64.so`. This means we have to create a build time dependency on `oneVPL-intel-gpu` to `intel-media-sdk` and add a `postInstall` hook that copies or links the the `libmfx-gen.so` from `oneVPL-intel-gpu` into the `MFX_MODULES_DIR`. `MFX_MODULES_DIR` defaults to the CMake library path.
