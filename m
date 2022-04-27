From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 09:08:54 +0000
Message-ID: <170583.rc859563782@nixpkgs.nixlore.dev>
In-Reply-To: <170583.rc859547879@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.rc859547879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r859563782
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -324,6 +325,53 @@ rec {
> [...]
> +         foo = "value";
> +         bar = "value";
> +       in ''
> +         ${lib.mkShellVars { inherit foo bar; }}
> +         [[ "$foo" == "$bar" ]]
> +       ''
> +  */
> +  mkShellVars = vars: concatStringsSep "\n" (lib.mapAttrsToList (name: value:

Indeed, I didn't think of that. I'd prefer keeping the implementation simple and going for the second option (always local). Same for `export`ed variables, let's let the user choose which variables to export explicitly (or use `set -a`).
