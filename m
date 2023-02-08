From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 16:33:45 +0000
Message-ID: <215324.rc1100394368@nixpkgs.nixlore.dev>
In-Reply-To: <215324.patch.b59b0230ae1e@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev> <215324.patch.b59b0230ae1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#discussion_r1100394368
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py
> @@ -395,6 +416,29 @@ def compact_list_attr(state: markdown_it.rules_core.StateCore) -> None:
> [...]
> +                    raise RuntimeError("this should be unreachable")
> +                kind, id, classes = parsed_attrs
> +                if kind == 'admonition':
> +                    token.type = 'admonition_open'
> +                    token.meta['kind'] = classes[0]
> +                    stack.append('admonition_close')
> +                else:
> +                    assert_never(kind)

```suggestion
                match _parse_blockattrs(token.info)):
                    case None:
                        # if we get here we've missed a possible case in the plugin validate function
                        raise RuntimeError("this should be unreachable")
                    case ('admonition', id, classes):
                        token.type = 'admonition_open'
                        token.meta['kind'] = classes[0]
                        stack.append('admonition_close')
                    case (kind, _id, _classes):
                        assert_never(kind)
```
