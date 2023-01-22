From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Sun, 22 Jan 2023 14:51:27 +0000
Message-ID: <211598.rc1083468794@nixpkgs.nixlore.dev>
In-Reply-To: <211598.rc1083424740@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.rc1083424740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1083468794
X-GitHub-Login: pennae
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

okay, "simply" undoing this wasn't going to happen. instead we've duplicated examples and defaults as a temporary hack, that way we can keep the previous contents and the pre-rendered docbook this PR expects to produce valid xml without thousands of large rendering differences. that hack will go away once we get rid of options-to-docbook.xsl (which is hopefully very soon).

all this mess just because `\n\n` had slightly convenient non-xml semantics :confused:
