From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add functions and documentation for escaping systemd Exec* directives
Date: Sun, 09 Jan 2022 09:38:12 +0000
Message-ID: <154113.rc780756718@nixpkgs.nixlore.dev>
In-Reply-To: <154113.patch.40a35299fa30@nixpkgs.nixlore.dev>
References: <154113@nixpkgs.nixlore.dev> <154113.patch.40a35299fa30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154113#discussion_r780756718
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -45,6 +45,23 @@ rec {
> [...]
> +  # a subset of these.
> +  # Additionally we escape % to disallow expansion of % specifiers. Any lone ;
> +  # in the input will be turned it ";" and thus lose its special meaning.
> +  # Every $ is escaped to $$, this makes it unnecessary to disable environment
> +  # substitution for the directive.
> +  escapeSystemdExecArg = arg:
> +    let
> +      s = builtins.toJSON (toString arg);

I don't think `toString` has the expected behavior when it comes to path values.

```suggestion
      s = builtins.toJSON "${arg}";
```

It would make sense to me for arg `[a b c]` to behave as an escaped stand-in for "${a} ${b} ${c}".
