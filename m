From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 25 Jan 2021 11:54:33 +0000
Message-ID: <100655.c766764292@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-766764292
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pressure-vessel is not *meant* to require `libGLX_indirect.so.0` to exist. Every time we check for it in capsule-capture-libs, we (should) use the `CAPTURE_FLAG_IF_EXISTS` flag (that's the `if-exists:` qualifier when it appears on the command-line, or hard-coded in capsule-capture-libs when expanding the `gl:` expression). As a result, what is meant to happen is: if you have it in the graphics provider, then you get it in the container; if you don't have it in the graphics provider, then the container won't have it either.

The general design principle is that whatever graphics drivers you have in the graphics provider (broken or working), we try to replicate that in the container. (The main exception to this is that if the dependencies are so broken that we can't `dlmopen()` a driver, we'll probably skip it.)

From a quick survey of the libcapsule and steam-runtime-tools source code, I think we're getting this right? But maybe there's a bug that I didn't see, in which case please send reports and/or patches.

As far as I understand it, `libGLX_indirect.so.0` is used for AIGLX (accelerated indirect GLX, in which a remote-X11 application submits GL commands to the X server, which talks to a real hardware driver on its behalf). Because the application is not necessarily even on the same machine as the X server, it cannot rely on being able to ask the X server which GLVND driver `libGLX_*.so.0` is the right one to choose; so it has to hard-code the special name `libGLX_indirect.so.0` and use that.

If you don't know that you are using AIGLX, then you are probably not.
