From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty does not include glibc in rpath
Date: Thu, 13 Apr 2023 22:29:46 +0000
Message-ID: <219213.c1507687170@nixpkgs.nixlore.dev>
In-Reply-To: <219213@nixpkgs.nixlore.dev>
References: <219213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219213#issuecomment-1507687170
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `--set-rpath` in alacritty.nix removes all default searching and break. Using `libglvnd` variables is not really a solution to it, given that `OpenGL` is not the only thing `dlopened` by alacritty, it also `dlopens` `libwayland` and `libX11`. Similar thing is done by other windowing libs, like `glfw` and `SDL`.

I think `alacritty` derivation already passes `x11` and `wayland` to `--set-rpath`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/terminal-emulators/alacritty/default.nix#L34-L49 . My suggestion to use `GL*` variables (as a workaround on non-NixOS) was only for mesa drivers. `alacritty` should still embed needed `RPATH`s to make the rest of libraries work.

Initial report claims `libc` and `libm` are loaded from the wrong location. I don't believe it's true.
