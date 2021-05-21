From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 18:31:14 +0000
Message-ID: <118232.rc637123812@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r637123812
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,291 @@
> [...]
> +            f"[{shell_version}] Downloading '{uuid}' v{extension_version}"
> +        )
> +        sha256, metadata = fetch_extension_data(uuid, str(extension_version))
> +        extension_versions[shell_version] = {
> +            "version": str(extension_version),
> +            "sha256": sha256,
> +            # The downloads are impure, their metadata.json may change at any time.
> +            # Thus, be back it up / pin it to remain deterministic

Adding a link to https://gitlab.gnome.org/Infrastructure/extensions-web/issues/137 to the comment would be helpful too.
