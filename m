From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Tue, 31 Aug 2021 12:15:40 +0000
Message-ID: <131618.rc699263844@nixpkgs.nixlore.dev>
In-Reply-To: <131618.rc698779778@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.rc698779778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r699263844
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

So, there's https://github.com/systemd/systemd/pull/20515, fixing most of this upstream, but I'm not sure if https://github.com/systemd/systemd/issues/20514#issuecomment-907301666 still is an issue.
