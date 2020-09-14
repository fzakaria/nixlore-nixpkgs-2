From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce `types.anything`
Date: Mon, 14 Sep 2020 22:28:13 +0000
Message-ID: <97119.rc488266493@nixpkgs.nixlore.dev>
In-Reply-To: <97119.rc487915675@nixpkgs.nixlore.dev>
References: <97119@nixpkgs.nixlore.dev> <97119.rc487915675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97119#discussion_r488266493
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -101,6 +101,42 @@ rec {
> [...]
> +            if getType def.value == type
> +            then type
> +            else throw "The option `${showOption loc}' has conflicting option types in ${showFiles (getFiles defs)}"
> +          ) (getType (head defs).value) defs;
> +
> +          mergeFunction = {
> +            # Recursively merge attribute sets
> +            set = (attrsOf anything).merge;

It merges recursively. So it first combines all attributes of the same name together, then merges those with the `anything` merge function, which errors if there's conflicting definitions. So no side has precedence.
