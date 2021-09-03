From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Fri, 03 Sep 2021 16:01:42 +0000
Message-ID: <131618.rc702011385@nixpkgs.nixlore.dev>
In-Reply-To: <131618.rc698779943@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.rc698779943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r702011385
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -152,18 +161,26 @@ stdenv.mkDerivation {
> [...]
> +    # The following two patches are part of a PR that was filed to fix those cases.
> +    # https://github.com/systemd/systemd/pull/20303
> +    ./0020-core-respect-install_sysconfdir_samples-in-meson-fil.patch
> +    ./0021-login-respect-install_sysconfdir_samples-in-meson-fi.patch
> +
> +    # In v248 or v249 we started to get in trouble due to our /etc/systemd/sytem being
> +    # a symlink and thus being treated differently by systemd. With the below
> +    # patch we mitigate that effect by special casing all our root unit dirs

It would probably still help to have it in the comment as well, so people touching this don't need to dig this from the history only.
