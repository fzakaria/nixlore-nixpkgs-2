From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: enable windows cross-compilation, make win-dll-hook link to distant dependancies
Date: Sun, 27 Aug 2023 18:44:16 +0000
Message-ID: <227818.rc1306706432@nixpkgs.nixlore.dev>
In-Reply-To: <227818.patch.a02761d722dd@nixpkgs.nixlore.dev>
References: <227818@nixpkgs.nixlore.dev> <227818.patch.a02761d722dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227818#discussion_r1306706432
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -1,23 +1,27 @@
> [...]
>  , sqlite
>  , tcl ? null, tk ? null, tix ? null, libX11 ? null, xorgproto ? null, x11Support ? false
>  , bluez ? null, bluezSupport ? false
>  , zlib
>  , tzdata ? null
> -, libxcrypt
> +, libxcrypt ? null
> +, withLibxcrypt ? !stdenv.hostPlatform.isWindows && (libxcrypt != null)

libxcrypt fix in https://github.com/NixOS/nixpkgs/pull/249656
