From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: improve error-message for undeclared options if prefix contains no options
Date: Tue, 18 Aug 2020 13:18:31 +0000
Message-ID: <95446.rc472186055@nixpkgs.nixlore.dev>
In-Reply-To: <95446.rc472135697@nixpkgs.nixlore.dev>
References: <95446@nixpkgs.nixlore.dev> <95446.rc472135697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95446#discussion_r472186055
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -115,8 +115,19 @@ rec {
> [...]
> +            firstDef = head merged.unmatchedDefns;
> +            baseMsg = "The option `${showOption (prefix ++ firstDef.prefix)}' defined in `${firstDef.file}' does not exist.";
> +          in
> +            if attrNames options == [ "_module" ]
> +              then throw ''
> +                ${baseMsg}
> +
> +                However it seems as there are no options defined in ${showOption (prefix ++ firstDef.prefix)}. Are you sure you've

Oof forgot that, sorry!
