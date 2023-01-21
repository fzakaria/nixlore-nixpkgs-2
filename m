From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Sat, 21 Jan 2023 09:37:29 +0000
Message-ID: <211598.rc1083268548@nixpkgs.nixlore.dev>
In-Reply-To: <211598.patch.f73d97ddfa84@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.patch.f73d97ddfa84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1083268548
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -208,19 +236,37 @@ def optionIs(option: Dict[str, Any], key: str, typ: str) -> bool:
> [...]
> +            option[key] = convertString(name, f"*{key.capitalize()}:*\n{option[key]['text']}")
> +        elif optionIs(option, key, 'literalExpression'):
> +            code = option[key]['text']
> +            if '\n' in code:
> +                docbook = convertString(name, f"```\n{code}\n```")
> +                option[key] = f"<para><emphasis>{key.capitalize()}:</emphasis></para> {docbook}"
> +            else:
> +                option[key] = convertString(name, f"*{key.capitalize()}:* ` {code} `")

```suggestion
                option[key] = convertString(name, f"*{key.capitalize()}:* `{code}`")
```

We might also want to check that `code` doesn't contain backticks
