From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Sun, 23 Jul 2023 16:02:40 +0000
Message-ID: <238392.rc1271473915@nixpkgs.nixlore.dev>
In-Reply-To: <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1271473915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ++ (optional enableBsp2 "--enable-bsp2")
> +    ++ (optional enableGles1 "--enable-gles1")
> +    ++ (optional enableGles2 "--enable-gles2")
> +    ++ (optional enableGl4es "--enable-gl4es")
> +    ++ (optional (!enableGl) "--disable-gl")
> +    ++ (optional (!enableSoft) "--disable-soft")
> +    ++ (optional enableUtils "--enable-utils")
> +    ++ (optional stdenv.is64bit "-8")

```suggestion
    ++ lib.optional dedicated "-d"
    ++ lib.optionals (gamedir != "valve") [ "--gamedir" gamedir ]
    ++ lib.optional enableBsp2 "--enable-bsp2"
    ++ lib.optional enableGles1 "--enable-gles1"
    ++ lib.optional enableGles2 "--enable-gles2"
    ++ lib.optional enableGl4es "--enable-gl4es"
    ++ lib.optional (!enableGl) "--disable-gl"
    ++ lib.optional (!enableSoft) "--disable-soft"
    ++ lib.optional enableUtils "--enable-utils"
    ++ lib.optional stdenv.is64bit "-8"
```
