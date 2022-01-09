From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add functions and documentation for escaping systemd Exec* directives
Date: Sun, 09 Jan 2022 10:25:01 +0000
Message-ID: <154113.rc780762101@nixpkgs.nixlore.dev>
In-Reply-To: <154113.rc780756718@nixpkgs.nixlore.dev>
References: <154113@nixpkgs.nixlore.dev> <154113.rc780756718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154113#discussion_r780762101
X-GitHub-Login: pennae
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

these two are designed to mimic escapeShellArgs closely (since they have a roughly similar purpose), so we took the `toString` from there as well. `escapeShellArgs` also allows ints and floats, these ideally should as well.

how about this? then we'd copy paths when they're used, but treat the rest the same.
```suggestion
      s = builtins.toJSON (if isPath arg then "${arg}" else toString arg);
```
