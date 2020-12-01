From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Tue, 01 Dec 2020 16:59:46 +0000
Message-ID: <97023.rc533572187@nixpkgs.nixlore.dev>
In-Reply-To: <97023.rc533265849@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev> <97023.rc533265849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#discussion_r533572187
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -116,6 +129,75 @@ rec {
> [...]
> +              }
> +            '';
> +            default = {};
> +            internal = prefix != [];
> +            type = types.attrsOf (types.submodule {
> +              options.enable = mkOption {
> +                description = ''
> +                  Whether to enable this check.

I don't think "last resort" is fitting here, as you can still enable it again after that (e.g. with `mkForce`). I'll just add an extra sentence along the lines of

> `Set this to <literal>false</literal> to not trigger any errors or warning messages for this check, e.g. in case you wish to ignore checks that don't apply to your case
