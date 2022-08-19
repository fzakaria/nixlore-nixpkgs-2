From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to get EGL working with Intel integrated graphics
Date: Fri, 19 Aug 2022 16:38:00 +0000
Message-ID: <169792.c1220876339@nixpkgs.nixlore.dev>
In-Reply-To: <169792@nixpkgs.nixlore.dev>
References: <169792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169792#issuecomment-1220876339
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I suffer from the same problem, but since I switched from 21.11 to 22.05, looking-glass-client (which relies on egl) is broken.
It quits with this message:
```
[E]  43025886882               egl.c:677  | egl_renderStartup              | Failed to get EGL display
[E]  43025886884              main.c:152  | renderThread                   | EGL render failed to start
```
I use a dedicated AMD gpu, no Intel integrated.
The same happens on unstable.

edit:
I noticed one difference when running eglinfo on 21.11 and unstable.
On unstable, I get this error, which is not there on 21.11:
```
MESA-LOADER: failed to open zink: /run/opengl-driver/lib/dri/zink_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load driver: zink
```
