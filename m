From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mindustry-wayland crashes
Date: Mon, 14 Nov 2022 11:12:43 +0000
Message-ID: <198903.c1313515668@nixpkgs.nixlore.dev>
In-Reply-To: <198903@nixpkgs.nixlore.dev>
References: <198903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198903#issuecomment-1313515668
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

( Some history: https://github.com/Anuken/Mindustry/issues/1393 )

I don't think this problem is related to how mindustry is packaged in nixpkgs.  I think this is just a bug in Mindustry / Arc.  Mindustry calls `glewInit()` in a static initializer block in `Arc/backends/backend-sdl/src/arc/backend/sdl/jni/SDLGL.java`.  This is way too early!  `glewInit()` should be called [_after_ the GL rendering context is created](https://glew.sourceforge.net/basic.html).

[Moving the glewInit call to SdlGraphics' constructor](https://github.com/NixOS/nixpkgs/files/10002295/mindustry-late-init-glew.patch.txt) appears to fix the problem.
