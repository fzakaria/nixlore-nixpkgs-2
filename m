From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 14:34:03 +0000
Message-ID: <118232.rc636969090@nixpkgs.nixlore.dev>
In-Reply-To: <118232.rc636857250@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.rc636857250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r636969090
X-GitHub-Login: piegamesde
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

That's a really good point. How well does Nix cope with arbitrary Unicode points in JSON strings? I fear that something will somehow break. Especially, does `ensure_ascii=False` give us any guarantees that no `\uXXXX` will ever be used?

I can still add it while keeping the existing code if you want, it'll at least make the `extensions.json` more readable (this includes package search descriptions etc.).
