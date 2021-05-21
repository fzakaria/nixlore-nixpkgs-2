From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 14:41:55 +0000
Message-ID: <118232.rc636975671@nixpkgs.nixlore.dev>
In-Reply-To: <118232.rc636857250@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.rc636857250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r636975671
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,281 @@
> [...]
> +
> +
> +def sanitize_string(string: str) -> str:
> +    """
> +    Replace thinkgs like "\\u0123" in strings. This is required for nix < 2.3.10, as it does not support "\\u"
> +    """
> +    # The encode-decode trick also produces "\\n", but Nix supports "\n".
> +    return string.encode("unicode-escape").decode().replace("\\n", "\n")

According to https://docs.python.org/3/library/json.html#character-encodings, it is garbage in – garbage out, so `\uxxxx` should never come out of it:

```Python console
>>> import json
>>> print(json.dumps(json.loads('"\uffff"'), ensure_ascii=False))
"￿"
```

Not sure about the Nix side, how it handles possible garbage.
