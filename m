From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Tue, 27 Jul 2021 05:46:54 +0000
Message-ID: <131618.rc677136043@nixpkgs.nixlore.dev>
In-Reply-To: <131618.patch.64556974b667@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.patch.64556974b667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r677136043
X-GitHub-Login: Mic92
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

Did you forgot to add these patches?
