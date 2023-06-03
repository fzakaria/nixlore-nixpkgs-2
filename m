From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-destkop-wayland: Failed to load GLES library: libGLESv2.so.2
Date: Sat, 03 Jun 2023 18:15:58 +0000
Message-ID: <158947.c1575106532@nixpkgs.nixlore.dev>
In-Reply-To: <158947@nixpkgs.nixlore.dev>
References: <158947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158947#issuecomment-1575106532
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news on this?
Recently `vscode` has been pretty unstable on `wayland` for me, often crashing on startup with the same error (but not always?!). (Later there are also some related warnings (e.g. `wayland_surface.cc(149)] Server doesn't support zcr_alpha_compositing_v1.`), but I think these are not supposed to be fatal... )

*EDIT:*
Interestingly, if I find an instance of `libglvnd-1.6.0` in my `nix` store, and just do

```
LD_LIBRARY_PATH=/nix/store/h20rb25nyc4jgcjnrs00mql7bx6glhlc-libglvnd-1.6.0/lib code --verbose | less
```

the error does not appear...

Might this be an issue with the `libGLES` bundled with electron (haven't checked how/whether `electron` is pulled in for `vscode` through `nixpkgs` or bundled upstream?)
