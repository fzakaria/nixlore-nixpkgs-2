From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] inspircd: init at 3.9.0
Date: Sun, 21 Mar 2021 13:37:40 +0000
Message-ID: <117073.rc598281371@nixpkgs.nixlore.dev>
In-Reply-To: <117073.rc598258957@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev> <117073.rc598258957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073#discussion_r598281371
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/inspircd/default.nix b/pkgs/servers/irc/inspircd/default.nix
> @@ -0,0 +1,218 @@
> [...]
> +      ++ lib.concatMap getLicenses extraInputs
> +      ++ lib.optionals (anyMembers extraModules libcModules) (getLicenses stdenv.cc.libc)
> +      # FIXME(sternenseemann): get license of used lib(std)c++ somehow
> +      ++ lib.optional (anyMembers extraModules libcxxModules) "Unknown"
> +      # Hack: Definitely prevent a hydra from building this package on
> +      # a GPL 2 incompatibility even if it is not in a top-level attribute,
> +      # but pulled in indirectly somehow.
> +      ++ lib.optional gpl2Conflict lib.licenses.unfree;

`hasUnfree` in `checkMeta` checks if any license is unfree and then sets the `meta.unfree` attribute accordingly if that's what you're referring to.

I like doing it this way because it then has all the licenses applying plus the hint that this combination creates a situation where it is unfree in a sense, i. e. we can't redistribute it.
