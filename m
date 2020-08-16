From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: improve error-message for undeclared options if prefix contains no options
Date: Sun, 16 Aug 2020 16:13:42 +0000
Message-ID: <95446.rc471130440@nixpkgs.nixlore.dev>
In-Reply-To: <95446.rc471123043@nixpkgs.nixlore.dev>
References: <95446@nixpkgs.nixlore.dev> <95446.rc471123043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95446#discussion_r471130440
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

@Infinisil updated the `removeAttrs` expression.
