From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Fri, 19 Mar 2021 10:00:22 +0000
Message-ID: <116826.rc597545781@nixpkgs.nixlore.dev>
In-Reply-To: <116826.r616232741@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.r616232741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r597545781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libftdi/1.x.nix b/pkgs/development/libraries/libftdi/1.x.nix
> @@ -1,47 +1,71 @@
> [...]
>  
>  assert cppSupport -> boost != null;
>  assert pythonSupport -> python3 != null && swig != null;
>  assert docSupport -> doxygen != null;
> -
> +let
> +  inherit (lib) optionals;
> +  onOff = a: if a then "ON" else "OFF";

There should be a lib function which does exactly this for cmake. I think it is call with or something.
