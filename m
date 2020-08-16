From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: improve error-message for undeclared options if prefix contains no options
Date: Sun, 16 Aug 2020 15:49:01 +0000
Message-ID: <95446.rc471127920@nixpkgs.nixlore.dev>
In-Reply-To: <95446.rc471123043@nixpkgs.nixlore.dev>
References: <95446@nixpkgs.nixlore.dev> <95446.rc471123043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95446#discussion_r471127920
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -115,8 +115,21 @@ rec {
> [...]
>        checkUnmatched =
>          if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
> -          let inherit (head merged.unmatchedDefns) file prefix;
> -          in throw "The option `${showOption prefix}' defined in `${file}' does not exist."
> +          let
> +            inherit (head merged.unmatchedDefns) file prefix;
> +            filteredSet = builtins.removeAttrs (attrByPath (sublist 0 (length prefix - 1) prefix) {} options)
> +              [ "_definedNames" "_module" ];

> What's the reason behind attrByPath (sublist 0 (length prefix - 1) prefix) {} options?

To retrieve the "parent" of the current option. I'd like to check whether there are any options defined.

> Also, no need to filter out _definedNames anymore

:+1:
