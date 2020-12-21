From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Mon, 21 Dec 2020 17:26:04 +0000
Message-ID: <104457.rc546833090@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc532110327@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc532110327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r546833090
X-GitHub-Login: catern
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

The use of Git INI is intentional: https://public-inbox.org/public-inbox-config.txt

public-inbox stores mailing list archives in a git repository, so it's tightly coupled with git.
