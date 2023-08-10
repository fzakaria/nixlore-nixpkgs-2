From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode missing libGLESv2.so, gpu accel disabled
Date: Thu, 10 Aug 2023 08:52:31 +0000
Message-ID: <248200.c1672823056@nixpkgs.nixlore.dev>
In-Reply-To: <248200@nixpkgs.nixlore.dev>
References: <248200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248200#issuecomment-1672823056
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I should go ahead and do the same for `libvulkan`, `libvk_swiftshader`, `libffmpeg` too.

Edit:

I tried linking libvulkan and libvk_swiftshader but it didn't change anything. I couldn't figure out where to find a `libffmpeg.so` so couldn't try that but I doubt it's related.

I also took a look at [chromium](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/browsers/chromium/common.nix) and tried `patchelf --set-rpath` in `postFixup`, both with `libGL` and `libglvnd`. But it complained about missing `libEGL.so` in `/lib/vscode` so that didn't work.
