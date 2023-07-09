From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Bulk updates
Date: Sun, 09 Jul 2023 23:50:58 +0000
Message-ID: <242545.rc1257570469@nixpkgs.nixlore.dev>
In-Reply-To: <242545.patch.9f12140ca197@nixpkgs.nixlore.dev>
References: <242545@nixpkgs.nixlore.dev> <242545.patch.9f12140ca197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242545#discussion_r1257570469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dialog/default.nix b/pkgs/tools/misc/dialog/default.nix
> @@ -3,25 +3,30 @@
> [...]
> +  version = "1.3-20230209";
>  
>    src = fetchurl {
> -    url = "ftp://ftp.invisible-island.net/dialog/dialog-${finalAttrs.version}.tgz";
> -    hash = "sha256-VEGJc9VZpGGwBpX6/mjfYvK8c9UGtDaCHXfKPfRUGQs=";
> +    urls = [
> +      "https://invisible-island.net/archives/dialog/dialog-${finalAttrs.version}.tgz"
> +      "ftp://ftp.invisible-island.net/dialog/dialog-${finalAttrs.version}.tgz"

We shouldn't use ftp as a fallback, it is very insecure.
