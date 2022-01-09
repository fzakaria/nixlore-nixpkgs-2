From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add functions and documentation for escaping systemd Exec* directives
Date: Sun, 09 Jan 2022 11:06:28 +0000
Message-ID: <154113.rc780766683@nixpkgs.nixlore.dev>
In-Reply-To: <154113.rc780757281@nixpkgs.nixlore.dev>
References: <154113@nixpkgs.nixlore.dev> <154113.rc780757281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154113#discussion_r780766683
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -45,6 +45,23 @@ rec {
> [...]
> +  escapeSystemdExecArg = arg:
> +    let
> +      s = builtins.toJSON (toString arg);
> +    in
> +      replaceChars [ "%" "$" ] [ "%%" "$$" ] s;
> +
> +  # Quotes a list of arguments into a single string for use in a Exec*
> +  # line. Environment substitution may still apply.

we've removed the whole thing about substitutions here. probably ends up being more confusing than helpful anyway.
