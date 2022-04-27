From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 13:29:24 +0000
Message-ID: <170583.rc859802541@nixpkgs.nixlore.dev>
In-Reply-To: <170583.rc859792271@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.rc859792271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r859802541
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -324,6 +325,65 @@ rec {
> [...]
> +
> +     Example:
> +       ''
> +         ${toShellVar foo "some string"}
> +         [[ "$foo" == "some string" ]]
> +       ''
> +  */
> +  toShellVar = name: value:

I'd like to keep these names short, even if they're not 100% accurate, so that reaching for them isn't a chore.

How about `isValidShellVar` → `isValidShellVariableName` instead to fix the inconsistency?
