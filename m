From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] inspircd: init at 3.9.0
Date: Sun, 21 Mar 2021 11:23:19 +0000
Message-ID: <117073.rc598263307@nixpkgs.nixlore.dev>
In-Reply-To: <117073.rc598259089@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev> <117073.rc598259089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073#discussion_r598263307
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/inspircd/default.nix b/pkgs/servers/irc/inspircd/default.nix
> @@ -0,0 +1,218 @@
> [...]
> +    # which I am not willing to do and can't test.
> +    # https://github.com/inspircd/inspircd/blob/master/win/README.txt
> +    platforms = lib.platforms.unix;
> +    homepage = "https://www.inspircd.org/";
> +  } // lib.optionalAttrs gpl2Conflict {
> +    # make sure we never distribute a GPLv2-violating module
> +    # in binary form. They can be built locally of course.
> +    hydraPlatforms = [];

Nope, only if a set of modules is enabled that causes a `gpl2Conflict` which isn't the case in the default set of enabled modules.
