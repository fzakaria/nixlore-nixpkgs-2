From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f3: clean-ups and compile on darwin
Date: Mon, 21 Sep 2020 06:53:37 +0000
Message-ID: <98365.rc491824178@nixpkgs.nixlore.dev>
In-Reply-To: <98365.patch.ec9ec3337581@nixpkgs.nixlore.dev>
References: <98365@nixpkgs.nixlore.dev> <98365.patch.ec9ec3337581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98365#discussion_r491824178
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/f3/default.nix b/pkgs/tools/filesystems/f3/default.nix
> @@ -1,38 +1,54 @@
> [...]
> -  buildFlags   = [ "all"                    # f3read, f3write
> -                   "extra"                  # f3brew, f3fix, f3probe
> -                 ];
> +  installFlags = [
> +    "PREFIX=$(out)"
> +    "install"
> +  ]
> +  ++ lib.optional stdenv.isLinux "install-extra";

These should go to `installTargets`, otherwise we have `make install PREFIX=$(out) install install-extra`.
