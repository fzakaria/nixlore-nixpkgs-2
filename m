From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Tue, 18 May 2021 12:36:55 +0000
Message-ID: <118232.rc634334853@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r634334853
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,278 @@
> [...]
> +}
> +
> +
> +# Keep track of all names that have been used till now to detect collisions.
> +# This works because we deterministically process all extensions in historical order
> +# The outer dict level is the shell version, as we are tracking duplicates only per same Shell version.
> +# key: shell version, value: Dict with key: pname, value: list of UUIDs with that pname
> +package_name_registry: Dict[str, Dict[str, List[str]]] = {}

Using type aliases might make it cleaner:

```python
Pname = str
ShellVersion = str
Uuid = str
Dict[ShellVersion, Dict[Pname, List[Uuid]]]
```

https://stackoverflow.com/questions/33045222/how-do-you-alias-a-type-in-python
