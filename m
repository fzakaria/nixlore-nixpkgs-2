From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: autocommit updates
Date: Tue, 08 Aug 2023 22:28:53 +0000
Message-ID: <247240.rc1287753426@nixpkgs.nixlore.dev>
In-Reply-To: <247240.patch.a56241ed7b80@nixpkgs.nixlore.dev>
References: <247240@nixpkgs.nixlore.dev> <247240.patch.a56241ed7b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247240#discussion_r1287753426
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/update_ides.py b/pkgs/applications/editors/jetbrains/update_ides.py
> @@ -74,6 +76,8 @@ def update_product(name, product):
>              download_url = product["url-template"].format(version=version_or_build_number, versionMajorMinor=version_number)
>              product["url"] = download_url
>              if "sha256" not in product or product.get("build_number") != new_build_number:
> +                fromVersions[name] = product["version"]
> +                toVersions[name] = new_version

and then do:
```suggestion
                toVersions = new_version
```
