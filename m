From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: improve error-message for undeclared options if prefix contains no options
Date: Tue, 18 Aug 2020 10:38:37 +0000
Message-ID: <95446.rc472082641@nixpkgs.nixlore.dev>
In-Reply-To: <95446.rc471799250@nixpkgs.nixlore.dev>
References: <95446@nixpkgs.nixlore.dev> <95446.rc471799250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95446#discussion_r472082641
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -115,8 +115,21 @@ rec {
> [...]
> -          in throw "The option `${showOption prefix}' defined in `${file}' does not exist."
> +          let
> +            inherit (head merged.unmatchedDefns) file prefix;
> +            filteredSet = builtins.removeAttrs (attrByPath (sublist 0 (length prefix - 1) prefix) {} options)
> +              [ "_module" ];
> +            baseMsg = "The option `${showOption (prefix)}' defined in `${file}' does not exist.";
> +          in
> +            if filteredSet == {}

Good catch!
