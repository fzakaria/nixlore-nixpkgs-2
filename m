From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Fri, 03 Sep 2021 16:01:09 +0000
Message-ID: <131618.rc702011086@nixpkgs.nixlore.dev>
In-Reply-To: <131618.rc698779778@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.rc698779778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r702011086
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -152,18 +161,26 @@ stdenv.mkDerivation {
> [...]
> +    ./0022-core-Handle-lookup-paths-being-symlinks.patch
> +
> +    # The way files are being tested for being executable changed in v248/v249
> +    # which caused our confinement setup to fail as we do not mount /proc by
> +    # default.
> +    # The issue has been reported upstream and this patch carries the upstream
> +    # fix for the same. Upstream now has a test for this scenario.
> +    # https://github.com/systemd/systemd/issues/20514

I'm not on Matrix, so can't follow, sorry. Can you provide a small gist here?
