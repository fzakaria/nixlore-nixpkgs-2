From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Thu, 31 Aug 2023 12:26:47 +0000
Message-ID: <238392.rc1311551960@nixpkgs.nixlore.dev>
In-Reply-To: <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1311551960
X-GitHub-Login: vs49688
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

You should set `XASH3D_RODIR`:
```
export XASH3D_RODIR="@out@/lib/xash3d"
```

I suggest `substituting` this to `$out/bin/xash3d` at install-time.

But then again, I'm biased ;)
