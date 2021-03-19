From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Fri, 19 Mar 2021 10:58:22 +0000
Message-ID: <116826.rc597588312@nixpkgs.nixlore.dev>
In-Reply-To: <116826.rc597545781@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.rc597545781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r597588312
X-GitHub-Login: OPNA2608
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

Nothing in lib.strings is really useful for this since all of the `{with,without,enable}Feature(As)` functions there return a Autoconf-styled switch (`--*-<feature>=<value>`) instead of CMake-styled one (`-D<FEATURE>=<VALUE>`). It's so trivial & common that it really *should* be in some library, but so far it's reimplemented all over the place…

https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/pkgs/development/libraries/stxxl/default.nix#L6
