From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 11:36:40 +0000
Message-ID: <118232.rc636849301@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r636849301
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,281 @@
> [...]
> +
> +
> +def pname_from_url(url: str) -> Tuple[str, str]:
> +    """
> +    Parse something like "/extension/1475/battery-time/" and output ("battery-time", "1475")
> +    """
> +
> +    url = url.split("/")  # type: ignore

Can’t wait for Python 3.10.

Details
```python
def pname_from_url(url):
    match url.split("/"):
        case ["", "extension", pk, slug, ""]:
            return pk, slug

    raise ValueError(f"Path “{url}” must match “/extension/:pk/:slug/”.")

url = "/extension/1475/battery-time/"
pk, slug = pname_from_url(url)
assert pk == "1475"
assert slug == "battery-time"
```
