From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 08:52:12 +0000
Message-ID: <170583.rc859547879@nixpkgs.nixlore.dev>
In-Reply-To: <170583.patch.535997fa52e1@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.patch.535997fa52e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r859547879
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

I wonder if perhaps there should be a well-known attribute for declaring a local variable? E.g., `vars._local`, when set the assignments would use `declare` and otherwise `declare -g`.

Should be noted that the current implementation would turn a Nix attribute set into a local shell variable while lists and atomic Nix values will be turned in global shell variables.
