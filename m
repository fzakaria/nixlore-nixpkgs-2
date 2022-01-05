From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Wed, 05 Jan 2022 20:17:06 +0000
Message-ID: <140669.rc779110055@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r779110055
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
> @@ -0,0 +1,512 @@
> [...]
> +        'remove': op_remove,
> +        'update': op_update,
> +        'list-generations': op_list_gens,
> +        'rollback': op_rollback,
> +    }
> +
> +    try:
> +        cmds[dst](args)

There's a nice trick you can do with argparser to relate a function to a particular subcommand:

```python
# For each subcommand, function pair:
subcommand.set_defaults(handler=handling_func)
# After parsing, run the given handler
args = parser.parse_args()
handler = args.handler
handler(args)
```
