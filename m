From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 12:01:11 +0000
Message-ID: <118232.rc636862834@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r636862834
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,281 @@
> [...]
> +    # append an ID number to make it unique. This is the first thing we have to do, as the filtering
> +    # may change over time and thus result in extensions being retroactively renamed. Which we don't want.
> +    (pname, pname_id) = pname_from_url(extension["link"])
> +
> +    for shell_version in shell_version_map.keys():
> +        if pname in package_name_registry[shell_version]:
> +            logging.warning(f"Package name '{pname}' is colliding.")
> +            package_name_registry[shell_version][pname] += [uuid]

Not fond of globals but we can change that later.
