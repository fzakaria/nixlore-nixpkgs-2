From: "shiryel" <shiryel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: 4.0-beta3 -> 4.0-beta10
Date: Thu, 05 Jan 2023 23:35:31 +0000
Message-ID: <208160.rc1062983302@nixpkgs.nixlore.dev>
In-Reply-To: <208160.rc1061608811@nixpkgs.nixlore.dev>
References: <208160@nixpkgs.nixlore.dev> <208160.rc1061608811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208160#discussion_r1062983302
X-GitHub-Login: shiryel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/xfixes.patch b/pkgs/development/tools/godot/4/xfixes.patch
> @@ -1,12 +1,12 @@
> [...]
> -         env.ParseConfig("pkg-config xrender --cflags --libs")
> -         env.ParseConfig("pkg-config xi --cflags --libs")
> -+        env.ParseConfig("pkg-config xfixes --cflags --libs")
> +@@ -192,6 +192,7 @@ def configure(env: "Environment"):
> +         env.ParseConfig("pkg-config xrandr --cflags")
> +         env.ParseConfig("pkg-config xrender --cflags")
> +         env.ParseConfig("pkg-config xi --cflags")
> ++        env.ParseConfig("pkg-config xfixes --cflags")

Yes, looks like `xfixes` comes together with some other `x*` lib on the distros that they use, but I'm not sure, [there's a closed PR about this issue](https://github.com/godotengine/godot/pull/59739).

For example, on archlinux `xfixes` is a [dependency of `xcursor`](https://archlinux.org/packages/extra/x86_64/libxcursor/)

From what I researched, looks like on nix some `x*` libs do share some others `x*` libs inside themselves, but not `xfixes` (at least from the point of view of `pkg-config`, since it can't find the lib)

Other related issues:
- [Nix build error (missing headers)](https://github.com/godotengine/godot/issues/59913)
- [xorg.libXi pkg-config does not include xorg.libXfixes cflags](https://github.com/NixOS/nixpkgs/issues/172748)
