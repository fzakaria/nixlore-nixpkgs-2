From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Sat, 28 Nov 2020 21:49:59 +0000
Message-ID: <104457.rc532110327@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r532110327
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,569 @@
> [...]
> +  iniAtom = with types; coercedTo singleIniAtom singleton (listOf singleIniAtom) // {
> +    description = singleIniAtom.description + " or a list of them for duplicate keys";
> +  };
> +  iniAttrs = with types; attrsOf (either (attrsOf iniAtom) iniAtom);
> +  gitIni = {
> +    type = with types; attrsOf iniAttrs;
> +    generate = name: value: pkgs.writeText name (generators.toGitINI value);
> +  };

Why does public-inbox use the Git INI format? Do they intentionally do that or is it coincidence that they're the same?

But yeah I agree that it makes sense to add `gitIni` to `pkgs.formats` since there's already a `lib.generators` for it
