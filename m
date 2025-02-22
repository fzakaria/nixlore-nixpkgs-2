From: "Narsil" <Narsil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Sat, 22 Feb 2025 10:59:09 +0000
Message-ID: <232458.c2676147054@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-2676147054
X-GitHub-Login: Narsil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I've encountered this too today.

PR https://github.com/NixOS/nixpkgs/pull/355470 fixes `nsys` but not `nsys-ui`. `nsys-ui` still complains about QT.

I've managed to somehow improve the situation slightly:
https://github.com/NixOS/nixpkgs/compare/master...Narsil:nixpkgs:fix/nsight
(Not creating a PR  since it's not functional yet).

Several problems I've encounterd:
- The library `libQtPropertyBrowser.so` cannot be patched by patchelf, therefore I change the rm script from `libQt*` to `libQt6*`.
- The QT plugins are not properly replaced. The  `nsys-ui` binary is now a shell script, and therefore I changed  `dontWrapQtApps=true;` and added `QtWrapApp` on the proper binary.
- This fixes the plugin issues, however when launching there's a missing symbol in `libqssl....` (the exact symbol I forgot but something `isBlackListed` which is defined in `qtbase/...` normally, but I couldn't find any trace of it in nixpkgs. To fix I simply delete that Plugin from the output.

Now the binary properly launches, but still fails because it cannot resolve the OpenGL driver, which is considers to be version `0` even if the string is resolved as `OpenGL ES 3.2 NVIDIA 565.77` (I am running on `nvidiaPackages.beta`).

I'm trying to see if other redist version work better, but I don't think I fully understand how `nsys-ui.bin` actually resolves openGL. I think having version 3.2 should enable it to work.

Note: Running on wayland.
