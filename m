From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 16:37:29 +0000
Message-ID: <215324.rc1100398910@nixpkgs.nixlore.dev>
In-Reply-To: <215324.patch.b59b0230ae1e@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev> <215324.patch.b59b0230ae1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#discussion_r1100398910
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py
> @@ -269,6 +275,21 @@ def _parse_attrs(s: str) -> Optional[tuple[Optional[str], list[str]]]:
> [...]
> +    # check that we actually support this kind of block, and that is adheres to
> +    # whetever restrictions we want to enforce for that kind of block.
> +    if len(classes) == 1 and classes[0] in get_args(AdmonitionKind):
> +        # don't want to support ids for admonitions just yet
> +        if id is not None:
> +            return None
> +        return ('admonition', id, classes)
> +    return None

```suggestion
    if (m := _ATTR_BLOCK_PATTERN.fullmatch(info)) is None:
        return None
    # check that we actually support this kind of block, and that is adheres to
    # whetever restrictions we want to enforce for that kind of block.
    match _parse_attrs(m[1])):
        case (id, [only_class]) \
            if only_class in get_args(AdmonitionKind) \
            and id is not None: # don't want to support ids for admonitions just yet
            return ('admonition', id, classes)
    return None
```
