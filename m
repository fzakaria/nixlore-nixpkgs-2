From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Sun, 22 Jan 2023 10:12:06 +0000
Message-ID: <211598.rc1083424740@nixpkgs.nixlore.dev>
In-Reply-To: <211598.patch.f73d97ddfa84@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.patch.f73d97ddfa84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1083424740
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -208,19 +236,48 @@ def optionIs(option: Dict[str, Any], key: str, typ: str) -> bool:
>          if '_type' not in option[key]: return False
>          return option[key]['_type'] == typ
>  
> +    def convertCode(name: str, option: Dict[str, Any], key: str):
> +        if optionIs(option, key, 'literalMD'):
> +            option[key] = convertString(name, f"*{key.capitalize()}:*\n{option[key]['text']}")

We're breaking the implicit convention, currently relied upon by nixos-search, that options.json has the same format as what `lib.optionAttrSetToDocList` outputs (up to changing a list into a dict indexed by `name`), and making it closer to an internal data structure destined for `options-to-docbook.xsl`.

We should either undo that (IMO best for now), or revert https://github.com/NixOS/nixos-search/pull/460 first.
