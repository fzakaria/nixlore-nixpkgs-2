From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 31 Jan 2021 18:24:56 +0000
Message-ID: <100655.c770426784@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770426784
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pressure-vessel assumes that if the Mesa GLX library is ${libdir}/libGLX_mesa.so.0, then the DRI drivers will be found in ${libdir}/dri, for an identical value of ${libdir}. We don't have a better way to do this: there's no real introspection mechanism.

That *should* be the case, but I think ldconfig is breaking it by resolving symlinks. 

ie. our system works something like this:

    /run/opengl-driver -> /nix/*-gl-stuff
    /nix/*-gl-stuff/lib/libGLX_mesa.so.0 -> /nix/*-mesa/lib/libGLX_mesa.so.0
    /nix/*-gl-stuff/lib/dri/*_dri.so

But when we run ldconfig, it resolves libGLX_mesa.so.0 to 

    /nix/*-mesa/lib/libGLX_mesa.so.0 

 I'll dig a little.
