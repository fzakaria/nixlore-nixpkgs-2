From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trrntzip: init at 1.1
Date: Fri, 02 Feb 2024 03:02:54 +0000
Message-ID: <253132.rc1475464941@nixpkgs.nixlore.dev>
In-Reply-To: <253132@nixpkgs.nixlore.dev>
References: <253132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253132#discussion_r1475464941
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/trrntzip/default.nix b/pkgs/tools/archivers/trrntzip/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    homepage = "https://github.com/0-wiz-0/trrntzip";
> +    license = with licenses; [
> +      # "This software includes code from minizip, which is part of zlib"
> +      licenses.zlib
> +
> +      gpl2Plus
> +    ];
> +    platforms = platforms.linux;

This looks like it should support a whole bunch of platforms (https://github.com/0-wiz-0/trrntzip/blob/main/src/platform.h, https://github.com/0-wiz-0/trrntzip/blob/main/src/platform.c). I don't know how difficult it would be to get it working on darwin, but I think it's better to list out the platforms we think upstream supports, and rather mark darwin as broken.

```suggestion
    platforms = with platforms; unix ++ windows;
```
