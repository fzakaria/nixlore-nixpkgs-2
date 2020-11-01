From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Sun, 01 Nov 2020 17:43:39 +0000
Message-ID: <102306.rc515650395@nixpkgs.nixlore.dev>
In-Reply-To: <102306.rc515645402@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.rc515645402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r515650395
X-GitHub-Login: SuperSandro2000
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

Yeah you are right. I think I copied this from the very old PR and did not think to much if it is actually required.
