From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Fri, 14 May 2021 09:40:43 +0000
Message-ID: <122322.rc632411166@nixpkgs.nixlore.dev>
In-Reply-To: <122322.rc628896940@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.rc628896940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r632411166
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -1,26 +1,43 @@
> [...]
> -  preConfigure = "sed -i 's/ginstall-info/install-info/g' doc/Makefile";
> -  installPhase = "mkdir -p $out/bin ; make PREFIX=$out install";
> +  buildInputs = [ texinfo readline texLive ];
> +
> +  preConfigure = ''
> +    sed -i 's/ginstall-info/install-info/g' doc/Makefile
> +    sed -i '/mktexlsr 2> \/dev\/null/d' Makefile
> +  '';

I'm having problems with escaping the `$(SHARE_DIR)` here 
```
/nix/store/6xss8bksa5hsjl981y9as0adrcyjfgkl-stdenv-linux/setup: line 86: SHARE_DIR: command not found
/nix/store/6xss8bksa5hsjl981y9as0adrcyjfgkl-stdenv-linux/setup: line 86: SHARE_DIR: command not found
substituteStream(): WARNING: pattern '$(SHARE_DIR)/man "$doc/share/man" \
  --replace /doc "$doc/share/doc" \
  --replace /info' doesn't match anything in file 'Config'
```
and it fails to substitute some, but not all, of the `--replace` arguments.
What is the magical sequence here? I tried `$` -> `\$` and `$` -> `$$`.

How would I replace the `/d` variant of `sed` by `substituteInPlace`? I don't see any `--delete` or similar option in the docs?
