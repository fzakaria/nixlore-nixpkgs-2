From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 20 Jan 2021 12:20:32 +0000
Message-ID: <100655.c763567744@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-763567744
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The changes relates to driver variables, like LIBGL_DRIVERS_PATH and VK_ICD_FILENAMES. VK_ICD_FILENAMES specifically needs to be set to paths that don't reference the sysroot, like plain /usr/lib/libname.so. But if we set that prior to launching Steam, it breaks the client's rendering.

I've had trouble with a similar fight between environment variables and a sysroot when trying to use `/run/host` for graphics drivers on Flatpak, and I think I've come to the conclusion that when pressure-vessel is told to use a sysroot other than `/` as the graphics provider, it should be ignoring the standard environment variables and instead passing a completely blank environment to the `SrtGraphics` object.

Maybe we also need a way to populate that environment non-trivially - for example an option or environment variable that does not affect the behaviour of programs that run outside the container, but will result in `VK_ICD_FILENAMES` being passed to `SrtGraphics` - but a completely blank environment would be a closer approximation than copying pressure-vessel-wrap's own execution environment.
