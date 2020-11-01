From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Sun, 01 Nov 2020 16:56:00 +0000
Message-ID: <102306.rc515645402@nixpkgs.nixlore.dev>
In-Reply-To: <102306.patch.f129829af1d3@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.patch.f129829af1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r515645402
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -98,12 +98,15 @@ let
>    disabledIf = x: drv:
>      if x then throw "${removePythonPrefix (drv.pname or drv.name)} not supported for interpreter ${python.executable}" else drv;
>  
> +  enabledIfDarwin = drv:
> +    if (!stdenv.isDarwin) then throw "${removePythonPrefix (drv.pname or drv.name)} can only be built on Darwin" else drv;

Let's not add more premature throws. The mechanism behind `meta.platforms` is perfectly capable of displaying the error message without messing with introspection too much.
