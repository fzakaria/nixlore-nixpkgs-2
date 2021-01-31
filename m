From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 31 Jan 2021 18:08:46 +0000
Message-ID: <100655.c770424048@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770424048
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is I'm not sure how to get it to pick up the DRI stack

pressure-vessel assumes that if the Mesa GLX library is `${libdir}/libGLX_mesa.so.0`, then the DRI drivers will be found in `${libdir}/dri`, for an identical value of `${libdir}`. We don't have a better way to do this: there's no real introspection mechanism.

If this is not the case in your setup then you can override it with the same environment variable that Mesa uses - I think it's `LIBGL_DRIVERS_PATH` or something? See `steam-runtime-tools/graphics.c` for the implementation.
