From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: improve error messages for multi-title manual chapters
Date: Thu, 02 Feb 2023 22:14:51 +0000
Message-ID: <214263.rc1095144114@nixpkgs.nixlore.dev>
In-Reply-To: <214263.patch.2d69e906812f@nixpkgs.nixlore.dev>
References: <214263@nixpkgs.nixlore.dev> <214263.patch.2d69e906812f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214263#discussion_r1095144114
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py
> @@ -1,12 +1,41 @@
> [...]
> +                print("", file=sys.stderr, end=sep)
> +                sep = "\n"
> +                buf = StringIO()
> +                pprint(arg, stream=buf)
> +                for l in buf.getvalue().splitlines():
> +                    print("\t", l, file=sys.stderr, sep="")
> +    else:
> +        print(e)

This is bit gnarly but when I tried to clean it up, I only got more nesting :woman_shrugging::

```python
match e:
    case Exception() | RuntimeError():
        args = e.args
        match args:
            case [str() as msg, *args]:
                print("\t", msg, file=sys.stderr, sep="")

        if len(args):
            print(f"\x1b[1;34mextra info:\x1b[0m", file=sys.stderr)
            sep = ""
            for arg in args:
                print("", file=sys.stderr, end=sep)
                sep = "\n"
                buf = StringIO()
                pprint(arg, stream=buf)
                print(textwrap.indent(buf.getvalue(), "\t"), file=sys.stderr, end="")
    case _:
        print(e)
```
