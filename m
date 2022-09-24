From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 24 Sep 2022 12:23:17 +0000
Message-ID: <191171.rc979236190@nixpkgs.nixlore.dev>
In-Reply-To: <191171.patch.0ada9fff8a86@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.patch.0ada9fff8a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r979236190
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -119,8 +119,22 @@ rec {
> [...]
>        # See the `optionDescriptionPhrase` function.
>      , descriptionClass ? null
> -    , # Function applied to each definition that should return true if
> -      # its type-correct, false otherwise.
> +    , # DO NOT USE WITHOUT KNOWING WHAT YOU ARE DOING
> +      # Function applied to each definition that must return false when a definition
> +      # does not match the type. It should not check more than the root of the value,
> +      # because evaluating contained reduces laziness, leading to unnecessary

```suggestion
      # because checking nested values reduces laziness, leading to unnecessary
```
