From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 08:55:31 +0000
Message-ID: <170583.rc859551044@nixpkgs.nixlore.dev>
In-Reply-To: <170583.rc859547879@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.rc859547879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r859551044
X-GitHub-Login: rycee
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

Alternatively, maybe we always should define local variables? This would discourage the use of global variables and the user could always override the behavior by calling `declare -g {varname}` themselves.
