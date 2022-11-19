From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Sat, 19 Nov 2022 08:23:34 +0000
Message-ID: <198825.rc1027055371@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027038965@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027038965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1027055371
X-GitHub-Login: samueldr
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

@SuperSandro2000 what is it that can't be done?

This here makes the package free-standing, self-sufficient and hermetic PATH-wise.

A stray `austin` binary in the PATH won't override the one the package is expected to be coherent with.

In fact, [looking at the implementation](https://github.com/P403n1x87/austin-python/blob/107db3b7fd88dafc35172f1b3eb4b15b7ed74ae0/austin/__init__.py#L286), I'd go as far as arguing the whole function should be stubbed out with the hardcoded path, but I don't know enough about the use case of providing multiple methods to find the binary here. (Which seems odd anyway...)
