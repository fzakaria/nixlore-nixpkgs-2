From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sun, 18 Jun 2023 22:14:38 +0000
Message-ID: <238331.rc1233394576@nixpkgs.nixlore.dev>
In-Reply-To: <238331.rc1233305043@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.rc1233305043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1233394576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5534,18 +5534,18 @@ with pkgs;
>    # example of an error which this fixes
>    # [Errno 8] Exec format error: './gdk3-scan'
>    mesonEmulatorHook =
> -    if (!stdenv.buildPlatform.canExecute stdenv.targetPlatform) then
> +    if (!lib.systems.canExecute stdenv.buildPlatform stdenv.targetPlatform) then

> Unrelated to this PR, but why does `targetPlatform` appear here, but nowhere else relating to `mesonEmulatorHook`? Seems to me this should also be `hostPlatform`.

It seems weird to me, but nixpkgs thinks of things like `pkg-config` and `meson` as having a `targetPlatform`.  So `mesonEmulatorHook`'s `targetPlatform` is the `hostPlatform` of the package that lists `mesonEmulatorHook` as a `nativeBuildInput`.

Pretend for a moment that `build.ninja` is a compiler (which itself is "compiled" by `meson`) and it might make sense.

IMHO if a package doesn't emit binaries, it should be built with `stdenv.targetPlatform==null` in order to eliminate an unnecessary degree of freedom.  But getting to that point is a big, long project.
