From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Tue, 27 Jul 2021 09:34:48 +0000
Message-ID: <131618.rc677284554@nixpkgs.nixlore.dev>
In-Reply-To: <131618.rc677136043@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.rc677136043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r677284554
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -152,18 +154,12 @@ stdenv.mkDerivation {
> [...]
> -      sha256 = "1g1lk95igaadg67kah9bpi4zsc01rg398sd1247ghjsvl5hxn4v4";
> -    })
> +    # In v249 a bunch of meson files had been touched as part of the migration to
> +    # jinja2 for templating. Unfortunately some of those files lost the `install_sysconfdir_samples` check.
> +    # The following two patches are part of a PR that was filed to fix those cases.
> +    # https://github.com/systemd/systemd/pull/20303
> +    ./0020-core-respect-install_sysconfdir_samples-in-meson-fil.patch
> +    ./0021-login-respect-install_sysconfdir_samples-in-meson-fi.patch

Yeah, I forgot to add them. Will force-push with them attached to the respective commits.

I don't want to fetchpatch them just yet as I hope that they'll not be required anymore by the time this is merged as they should be part of a stable systemd release (or at least the stable branch).
