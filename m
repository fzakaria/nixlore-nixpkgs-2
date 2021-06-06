From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix nixos test
Date: Sun, 06 Jun 2021 17:11:00 +0000
Message-ID: <125959.rc646160816@nixpkgs.nixlore.dev>
In-Reply-To: <125959.rc646153179@nixpkgs.nixlore.dev>
References: <125959@nixpkgs.nixlore.dev> <125959.rc646153179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125959#discussion_r646160816
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene/0001-meson-add-options-for-tests-installation-dirs.patch b/pkgs/development/libraries/graphene/0001-meson-add-options-for-tests-installation-dirs.patch
> @@ -71,7 +71,12 @@ index 77281f5..c4c7fac 100644
> [...]
>         env: ['MUTEST_OUTPUT=tap'],
>         protocol: 'tap',
> -@@ -70,13 +79,13 @@ if build_gir and host_system == 'linux' and not meson.is_cross_build()
> +@@ -66,17 +75,18 @@ endif
> + if build_gir and host_system == 'linux' and not meson.is_cross_build()
> +   foreach unit: ['introspection.py']
> +     wrapper = '@0@.test'.format(unit)
> ++	install_data(unit, install_dir: test_bindir)

https://github.com/NixOS/nixpkgs/pull/125959
