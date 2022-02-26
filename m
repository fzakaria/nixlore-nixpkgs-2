From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Sat, 26 Feb 2022 00:03:59 +0000
Message-ID: <156533.rc815229558@nixpkgs.nixlore.dev>
In-Reply-To: <156533.rc814996412@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.rc814996412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r815229558
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -475,26 +474,54 @@ rec {
> [...]
> +      optionTreeToOption = decl:
> +        if isOption decl.options
> +        then decl
> +        else decl // {
> +            options = mkOption {
> +              type = types.submoduleWith {
> +                modules = [ { options = decl.options; } ];
> +              };

`submodule` is the legacy one, but yeah, not great. Seems like "don't care" needs to be representable and pick `true` as the default. `false` was probably a bad idea.
