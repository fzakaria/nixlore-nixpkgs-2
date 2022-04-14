From: "AnatolyPopov" <AnatolyPopov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jetbrains update script fixes
Date: Thu, 14 Apr 2022 10:48:25 +0000
Message-ID: <167862.rc850323579@nixpkgs.nixlore.dev>
In-Reply-To: <167862.rc850048966@nixpkgs.nixlore.dev>
References: <167862@nixpkgs.nixlore.dev> <167862.rc850048966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167862#discussion_r850323579
X-GitHub-Login: AnatolyPopov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/update.py b/pkgs/applications/editors/jetbrains/update.py
> @@ -63,18 +62,21 @@ def update_product(name, product):
> [...]
> +            download_url = product["url-template"].format(version=version_or_build_number, versionMajorMinor=version_number)
> +            product["version-major-minor"] = version_number
>              product["url"] = download_url
> -            product["version-major-minor"] = version_major_minor
> -            if "sha256" not in product or product.get("version") != version:
> -                logging.info("Found a newer version %s.", version)
> -                product["version"] = version
> +            product["version"] = build["@version"]

Seems this line is not needed at all. If `version` requires update the we will get into the `if` statement and update it, otherwise it should not be changed.
