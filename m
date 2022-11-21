From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Mon, 21 Nov 2022 19:38:28 +0000
Message-ID: <198825.rc1028449996@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027038965@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027038965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1028449996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/austin-python/default.nix b/pkgs/development/python-modules/austin-python/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    # Fixup paths to dependencies usually found in PATH.
> +    substituteInPlace austin/tools/resolve.py \
> +      --replace '"addr2line"' '"${stdenv.cc.bintools}/bin/addr2line"'
> +    ${if austin == null then ""
> +      else ''
> +        substituteInPlace austin/__init__.py \
> +          --replace 'return self.BINARY' 'return "${austin}/bin/austin"'
> +      ''}

> PR as a whole is working fine

It is right now but pip is very picky about its inputs and if two of them have the same package name but other store paths you will receive an error. If this wouldn't be in place we could end up with the package being in the build inputs which would create an empty output.

This means we should reduce the amount of options for pythonPackages to a bare minimum.
