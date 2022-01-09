From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Sun, 09 Jan 2022 18:18:23 +0000
Message-ID: <154154.rc780815213@nixpkgs.nixlore.dev>
In-Reply-To: <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev> <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#discussion_r780815213
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -231,6 +231,79 @@ in rec {
> [...]
> +        type = with types; listOf (oneOf [ str systemdCommandExpansion int float ]);
> +        description = ''
> +          Arguments passed to the command. Arguments will not be expanded
> +          by systemd unless requested.
> +
> +          To expand an environment variable `X` use `{ env = "X"; }`.
> +
> +          To apply all systemd substitutions to a string use `{ substitute = "..."; }`.

Reference the "specifiers"
```suggestion
          To apply all systemd substitutions to a string use <literal>{ substitute = "..."; }</literal>.
          
          See "Specifiers" in <literal>man systemd.unit</literal> for `%` syntax.
```
and yeah, it's still docbook here. :/
