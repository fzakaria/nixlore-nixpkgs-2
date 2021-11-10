From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Wed, 10 Nov 2021 16:48:13 +0000
Message-ID: <145296.rc746785985@nixpkgs.nixlore.dev>
In-Reply-To: <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r746785985
X-GitHub-Login: thiagokokada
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

Can you please add some documentation on how to use this function?

Example: https://github.com/NixOS/nixpkgs/blob/master/lib/attrsets.nix#L15-L23
