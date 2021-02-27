From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: disable asm on aarch64-darwin
Date: Sat, 27 Feb 2021 18:38:25 +0000
Message-ID: <113751.c787116856@nixpkgs.nixlore.dev>
In-Reply-To: <113751@nixpkgs.nixlore.dev>
References: <113751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113751#issuecomment-787116856
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really know anything about either mesa or libglvnd to say whether one should depend on the other on macOS. It's quite possible that it doesn't make sense and Nix should remove the dependency on macOS.

I only use Linux but I'd assume that neither `libglvnd` nor `mesa.drivers` are required on macOS. `mesa.drivers` is generally only required on NixOS (and outside of NixOS minor hacks are required to even use it, at least AFAIK).

`pkgs/development/libraries/mesa/stubs.nix` currently states the following:
>   On macOS, libglvnd is not supported, so we just use what mesa
>   build. We need to also include OpenGL.framework, and some
>   extra tricks to go along with. We add mesa’s libGLX to support
>   the X extensions to OpenGL.

So I guess removing `libglvnd` as a dependency for `*-darwin` would be ideal (it might also be possible to replace `mesa` with `OpenGL.framework` (I have no idea what the latter includes though) but that's likely unrealistic as it would require too much effort).
Anyway, Apple stuff is not my area at all...
