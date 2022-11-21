From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Mon, 21 Nov 2022 20:00:20 +0000
Message-ID: <198825.rc1028466822@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027038965@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027038965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1028466822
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

I understand the theoretical problem you're referring to, but it very obviously does not apply to this situation. There is no reason to override this parameter other than to break the circular dependency, and it's documented as such. The likelihood of two conflicting versions ending up in the same closure is pretty much 0.

The exact same thing could be done without explicitly adding options too, e.g.  `austin` depending on `austin-python.override { austin = some-dummy-derivation; }` (instead of null), it's just uglier and hackier and doesn't properly document the circular dependency problem as part of the `austin-python` derivation.
