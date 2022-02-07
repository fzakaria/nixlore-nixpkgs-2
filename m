From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Mon, 07 Feb 2022 19:20:48 +0000
Message-ID: <158034.rc800982336@nixpkgs.nixlore.dev>
In-Reply-To: <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r800982336
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,98 @@
> [...]
> +in
> +{
> +  options = {
> +    environment.wordlist = {
> +      enable = mkEnableOption "wordlist environment variables.";
> +
> +      lists = mkOption {
> +        type = (types.nonEmptyListOf specType);

```suggestion
        type = types.attrsOf (types.nonEmptyListOf types.path);
```
the merging behaviour you get out of lists is probably not what you want. if you have two places that add an entry for `WORDLIST` then only one of those entries will be used, the other will be silently ignored—and which is ignored is not immediately clear. two entries for the same variable should probably be merged instead (or diagnosed as an error), using `attrsOf` does this automatically. also suggesting to use only lists of paths as sources for precisely this reason; lists merge well and don't give the impression that only a single file goes into a wordlist.
