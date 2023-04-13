From: "kchibisov" <kchibisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty does not include glibc in rpath
Date: Thu, 13 Apr 2023 21:57:11 +0000
Message-ID: <219213.c1507655801@nixpkgs.nixlore.dev>
In-Reply-To: <219213@nixpkgs.nixlore.dev>
References: <219213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219213#issuecomment-1507655801
X-GitHub-Login: kchibisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `--set-rpath` in alacritty.nix removes all default searching and break. Using `libglvnd` variables is not really a solution to it, given that `OpenGL` is not the only thing `dlopened` by alacritty, it also `dlopens` `libwayland` and `libX11`. Similar thing is done by other windowing libs, like `glfw` and `SDL`.
