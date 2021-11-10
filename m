From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 5.30.0 -> 5.31.1
Date: Wed, 10 Nov 2021 22:41:33 +0000
Message-ID: <145427.rc747042259@nixpkgs.nixlore.dev>
In-Reply-To: <145427.patch.ea0fb50c6c5c@nixpkgs.nixlore.dev>
References: <145427@nixpkgs.nixlore.dev> <145427.patch.ea0fb50c6c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145427#discussion_r747042259
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -27,20 +27,21 @@
> [...]
>      #  allow for plugin update check, but no calibre version check
>      (fetchpatch {
>        name = "0001_only_plugin_update.patch";
> -      url =
> -        "https://sources.debian.org/data/main/c/calibre/${version}%2Bdfsg-1/debian/patches/0001-only-plugin-update.patch";
> +      # this patch doesn't change frequently, so point it to a version available on a
> +      # stable Debian release to avoid it being removed later
> +      url = "https://sources.debian.org/data/main/c/calibre/5.12.0+dfsg-1/debian/patches/0001-only-plugin-update.patch";

Alternatively, you could fetch it from the original git repo: https://github.com/debian-calibre/calibre/
(obtained via the VCS link on  https://sources.debian.org/src/calibre/5.31.1+dfsg-3/ )
