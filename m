From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Sat, 19 Nov 2022 07:29:46 +0000
Message-ID: <198825.rc1027049666@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027038965@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027038965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1027049666
X-GitHub-Login: delroth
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

I'm very confused: why? Clearly we can, since this PR as a whole is working fine, so you must be talking about a policy I don't know about. What is that policy?

Patching packages to find executable dependencies from the Nix store instead of relying on PATH lookup is completely standard for Nix AFAIK. Otherwise the only way to use this library will be to have `  austin` in $PATH, since the library is just a wrapper around executing the C program.
