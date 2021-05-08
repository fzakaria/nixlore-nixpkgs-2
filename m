From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glcontext: init at 2.3.3 and add as moderngl dep
Date: Sat, 08 May 2021 16:32:24 +0000
Message-ID: <121439.c835421640@nixpkgs.nixlore.dev>
In-Reply-To: <121439@nixpkgs.nixlore.dev>
References: <121439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121439#issuecomment-835421640
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged this myself but never got around to submitting a PR. I patched the source directly as follows to set up the default paths to the GL libraries:
```
  postPatch = ''
    substituteInPlace glcontext/x11.cpp \
      --replace '"libGL.so"' '"${libGL}/lib/libGL.so"' \
      --replace '"libX11.so"' '"${libX11}/lib/libX11.so"'
    substituteInPlace glcontext/egl.cpp \
      --replace '"libGL.so"' '"${libGL}/lib/libGL.so"' \
      --replace '"libEGL.so"' '"${libGL}/lib/libEGL.so"'
  '';
```

These libraries are always loaded dynamically so without patching them the buildInputs libGL and libX11 aren't used and the user of the library has to set up environment variables or config options to get glcontext to find them, as had to be done in the checkPhase here. It's annoying because it doesn't work out of the box.

I'm not claiming my exact code is the best, but I think that's how it should be done in this package too. There is precedent for this in other packages, like [pyopengl](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/development/python-modules/pyopengl/default.nix#L22) and [eduke32](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/games/eduke32/default.nix#L35).
