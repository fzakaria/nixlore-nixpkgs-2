From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonFull: add BlueZ support
Date: Mon, 22 Jun 2020 14:25:13 +0000
Message-ID: <91281.rc443597122@nixpkgs.nixlore.dev>
In-Reply-To: <91281.rc443501818@nixpkgs.nixlore.dev>
References: <91281@nixpkgs.nixlore.dev> <91281.rc443501818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91281#discussion_r443597122
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -40,6 +41,10 @@ assert x11Support -> tcl != null
>                    && tk != null
>                    && xorgproto != null
>                    && libX11 != null;
> +
> +assert bluezSupport -> sourceVersion.major == "3"

I understand, but this expression is never called for Python 2. Python 2 has its own expression, thus there is no need to check major version.
