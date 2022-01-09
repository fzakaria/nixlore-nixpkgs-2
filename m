From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add functions and documentation for escaping systemd Exec* directives
Date: Sun, 09 Jan 2022 10:29:30 +0000
Message-ID: <154113.rc780762518@nixpkgs.nixlore.dev>
In-Reply-To: <154113.rc780756718@nixpkgs.nixlore.dev>
References: <154113@nixpkgs.nixlore.dev> <154113.rc780756718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154113#discussion_r780762518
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

That makes sense. Maybe disallow attrsets and lists though, because those must be converted to a string beforehand anyway, and it's not something we should do for the caller. `null` should probably be an error or filtered out like `builtins.derivation` does.
At this point I think we'd better explicitly enumerate the types we do support.
