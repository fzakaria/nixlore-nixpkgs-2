From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 09 Sep 2022 18:31:29 +0000
Message-ID: <189318.rc967362238@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc967354279@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc967354279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r967362238
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -241,9 +250,32 @@ def optionIs(option: Dict[str, Any], key: str, typ: str) -> bool:
> [...]
>  hasWarnings = False
>  for (k, v) in options.items():
> +    if warnOnDocbook:
> +        if isinstance(v.value.get('description', {}), str):
> +            hasWarnings = True
> +            print(
> +                f"\x1b[1;31m{severity}: option {v.name} description uses DocBook\x1b[0m",
> +                file=sys.stderr)

because we've never seen `literalDocBook` used there (and haven't checked whether the stylesheet supports it either, if it does we should add that check)
