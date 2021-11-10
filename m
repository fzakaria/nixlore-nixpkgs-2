From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Wed, 10 Nov 2021 19:36:38 +0000
Message-ID: <145296.rc746927268@nixpkgs.nixlore.dev>
In-Reply-To: <145296.rc746785985@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.rc746785985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r746927268
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,43 @@
> [...]
> +  inherit (lib.lists) flatten any;
> +  inherit (lib.asserts) assertMsg;
> +  inherit (builtins) hasAttr length concatStringsSep mapAttrs attrValues tryEval;
> +
> +  isAttr = types.attrs.check;
> +in
> +rec {
> +  hasMaintainer = p:

I've decomposed that in a few more, added a bit of documentation for all.
