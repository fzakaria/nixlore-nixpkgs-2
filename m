From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 12:34:10 +0000
Message-ID: <170583.rc859742810@nixpkgs.nixlore.dev>
In-Reply-To: <170583.rc859547879@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.rc859547879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r859742810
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

Ah, but there's a problem: the `declare` built-in is not specified by POSIX (and e.g. Dash or busybox `sh` don't understand `declare a=b`).

Since this should absolutely be POSIX compatible for string variables, and I still don't want to complicate the implementation, users will have to mark variables local explicitly. I think this is acceptable given that it should be a rare use case.
