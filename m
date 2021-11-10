From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Wed, 10 Nov 2021 18:57:35 +0000
Message-ID: <145296.rc746895147@nixpkgs.nixlore.dev>
In-Reply-To: <145296.rc746550993@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.rc746550993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r746895147
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,43 @@
> +{ lib }:
> +let
> +  inherit (lib) types optional isDerivation;
> +  inherit (lib.lists) flatten any;
> +  inherit (lib.asserts) assertMsg;
> +  inherit (builtins) hasAttr length concatStringsSep mapAttrs attrValues tryEval;

I think it's good the way it is — it makes it the uses of the functions concise without leaving it confusing where the functions are coming from.  Although all the functions you're importing from `lib.lists` and `lib.attrsets` are exported at the top level of lib, so you could reduce the lib imports to a single line.
