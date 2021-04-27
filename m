From: "wagnerf42" <wagnerf42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 not working: using the wrong libGL.so file
Date: Tue, 27 Apr 2021 08:13:35 +0000
Message-ID: <120602.c827411396@nixpkgs.nixlore.dev>
In-Reply-To: <120602@nixpkgs.nixlore.dev>
References: <120602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120602#issuecomment-827411396
X-GitHub-Login: wagnerf42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, some more news.

what is happening is that when launching glxgears it is asking the xserver what to use.
using strace i can see
`access("/home/wagnerf/.Xauthority", R_OK) = 0 `
and a bit below after chatting with X:
`openat(AT_FDCWD, "/run/opengl-driver/lib/tls/x86_64/x86_64/libGLX_indirect.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT`

so that's where the rpath is being used.
it is because there is a dlopen on line 431 of [libglxmapping.c](https://github.com/NVIDIA/libglvnd/blob/e1a42895442ae04c0fd3c91a2768f60ca7dbdcab/src/GLX/libglxmapping.c) in libglvnd.

if i do the same strace an a working (non nvidia) machine it would follow the same pattern but open
/run/opengl-driver/lib/libGLX_mesa.so.0 succesfully.


so the rpath is good the only question is why is it trying to use libGLX_indirect (which does not exist) and not libGL
