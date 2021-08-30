From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Mon, 30 Aug 2021 20:19:24 +0000
Message-ID: <131618.rc698779943@nixpkgs.nixlore.dev>
In-Reply-To: <131618.patch.64556974b667@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.patch.64556974b667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r698779943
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

Has there a PR with this being sent upstream, and can you link to it from here?
