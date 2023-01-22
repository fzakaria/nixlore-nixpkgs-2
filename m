From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Sun, 22 Jan 2023 15:39:59 +0000
Message-ID: <211598.rc1083477858@nixpkgs.nixlore.dev>
In-Reply-To: <211598.rc1083424740@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.rc1083424740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1083477858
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

> once we get rid of options-to-docbook.xsl

What's the plan for that? Wouldn't we need to forbid DocBook descriptions / literalDocBook first?
