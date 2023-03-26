From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use subcommands in plugin updaters
Date: Sun, 26 Mar 2023 18:28:22 +0000
Message-ID: <223164.rc1148613022@nixpkgs.nixlore.dev>
In-Reply-To: <223164.patch.12c176a5e6ef@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev> <223164.patch.12c176a5e6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164#discussion_r1148613022
X-GitHub-Login: mrcjkb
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

What would the impact of this change be on the frequency of plugin updates?
Is this script run periodically by a maintainer, or does nixpkgs rely on new plugin additions for plugin updates?
