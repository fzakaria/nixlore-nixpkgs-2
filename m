From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use subcommands in plugin updaters
Date: Mon, 27 Mar 2023 00:29:30 +0000
Message-ID: <223164.rc1148683509@nixpkgs.nixlore.dev>
In-Reply-To: <223164.rc1148613022@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev> <223164.rc1148613022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164#discussion_r1148683509
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -395,59 +426,97 @@ def rewrite_input(self, *args, **kwargs):
> [...]
> +        pupdate = subparsers.add_parser(
> +            "update", parents=[common],
> +            # parents= just copies arguments, not the actual help !
> +            description="Update all or a subset of existing plugins",
> +            add_help=False,
> +        )
> +        pupdate.set_defaults(func=self.update)
> +        return main

the goal is to make the script more robust, e.g. right now it always need to update the plugins, which sometimes fail. I wish we could just keep the file as is and just add a plugin, hence the PR.
