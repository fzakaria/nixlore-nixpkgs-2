From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 12:04:41 +0000
Message-ID: <170583.rc859710638@nixpkgs.nixlore.dev>
In-Reply-To: <170583.patch.535997fa52e1@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.patch.535997fa52e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r859710638
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -324,6 +325,53 @@ rec {
> [...]
> +       isValidShellVar "0-bad.jpg"
> +       => false
> +  */
> +  isValidShellVar = name: match "[a-zA-Z_][a-zA-Z0-9_]*" name != null;
> +
> +  /* Make shell variables from Nix variables.
> +
> +     This function expects an attribute set of key-value pairs to be translated

```suggestion
     This function takes an attribute set and translates it into
```
