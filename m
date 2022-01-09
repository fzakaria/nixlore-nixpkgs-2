From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Sun, 09 Jan 2022 18:12:36 +0000
Message-ID: <154154.rc780814617@nixpkgs.nixlore.dev>
In-Reply-To: <154154.patch.890177bc711c@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev> <154154.patch.890177bc711c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#discussion_r780814617
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -45,6 +45,23 @@ rec {
> [...]
> +  # Quotes an argument for use in Exec* service lines.
> +  # systemd accepts "-quoted strings with escape sequences, toJSON produces
> +  # a subset of these.
> +  # Additionally we escape % to disallow expansion of % specifiers. Any lone ;
> +  # in the input will be turned it ";" and thus lose its special meaning.
> +  # Every $ is escaped to $$, this makes it unnecessary to disable environment
> +  # substitution for the directive.
> +  escapeSystemdExecArg = arg:

You could move this to the systemd module. `utils.nix` is not a great place to be.
