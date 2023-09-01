From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Fri, 01 Sep 2023 09:22:17 +0000
Message-ID: <238392.rc1312794327@nixpkgs.nixlore.dev>
In-Reply-To: <238392.rc1311551960@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.rc1311551960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1312794327
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/wrapper.nix b/pkgs/games/xash3d/wrapper.nix
> @@ -0,0 +1,59 @@
> [...]
> +, dllname ? name # ARGH why couldn't this just be always name (e.g. "opfor")
> +}:
> +
> +let
> +  description = "${fullname} running using the Xash3D engine, a GoldSrc reimplementation";
> +
> +  wrapper = writeShellScriptBin "xash3d-${name}" ''
> +    export XASH3D_EXTRAS_PAK1=${xash3d-unwrapped}/share/xash3d/valve/extras.pk3

Why setting it ? First of all `$XASH3D_RODIR` is the directory to the assets, so why should it be `@out@/lib/xash3d` ? When not specified it defaults to `$XASH3D_BASEDIR` which is exactly what we want. `$XASH3D_BASEDIR` is a directory to which Xash3D can write, it's where it puts screenshots for example. That's how the whole structure looks like:
```
$ tree -L 1 ~/.local/share/xash3d
~/.local/share/xash3d
├── bshift
├── gearbox
└── valve
```
`$XASH3D_BASEDIR` and `$XASH3D_RODIR` are both set to `~/.local/share/xash3d`.
