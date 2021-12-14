From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Meson: init at 0.60.2
Date: Tue, 14 Dec 2021 02:18:57 +0000
Message-ID: <150486.rc768266265@nixpkgs.nixlore.dev>
In-Reply-To: <150486.patch.c401c98393d3@nixpkgs.nixlore.dev>
References: <150486@nixpkgs.nixlore.dev> <150486.patch.c401c98393d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150486#discussion_r768266265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/0.60/more-env-vars.patch b/pkgs/development/tools/build-managers/meson/0.60/more-env-vars.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- meson-0.60.2-old/mesonbuild/environment.py	2021-11-02 16:58:13.000000000 -0300
> ++++ meson-0.60.2-new/mesonbuild/environment.py	2021-12-12 17:44:00.350499307 -0300
> +@@ -68,7 +68,7 @@
> +         # compiling we fall back on the unprefixed host version. This
> +         # allows native builds to never need to worry about the 'BUILD_*'
> +         # ones.
> +-        ([var_name + '_FOR_BUILD'] if is_cross else [var_name]),
> ++        [var_name + '_FOR_BUILD'] ++ ([] if is_cross else [var_name]),

This does not look correct at all.
