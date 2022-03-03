From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Thu, 03 Mar 2022 18:13:33 +0000
Message-ID: <156533.rc818934267@nixpkgs.nixlore.dev>
In-Reply-To: <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r818934267
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -474,26 +488,58 @@ rec {
> [...]
> +      optionTreeToOption = decl:
> +        if isOption decl.options
> +        then decl
> +        else decl // {
> +            options = mkOption {
> +              type = types.submoduleWith {
> +                modules = [ { options = decl.options; } ];
> +                shorthandOnlyDefinesConfig = null;

This should have a comment explaining the reasoning behind this: How it's a bit hacky but needed as a default, that `null` is only an internally valid value, that it's only safe here because of the merging function patch and because it's always going to be merged with at least one other module.

In the future this might become obsolete with https://github.com/NixOS/nixpkgs/issues/162398
