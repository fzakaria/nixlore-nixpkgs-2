From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Wed, 10 Nov 2021 15:13:19 +0000
Message-ID: <144779.rc746685563@nixpkgs.nixlore.dev>
In-Reply-To: <144779.patch.a1dac211ae28@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev> <144779.patch.a1dac211ae28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#discussion_r746685563
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/boost-Do-not-add-system-paths-on-nix.patch b/pkgs/development/tools/build-managers/meson/boost-Do-not-add-system-paths-on-nix.patch
> @@ -1,26 +1,9 @@
> [...]
>  +++ b/mesonbuild/dependencies/boost.py
> -@@ -643,22 +643,7 @@ class BoostDependency(ExternalDependency):
> -             roots += [x for x in candidates if x.name.lower().startswith('boost') and x.is_dir()]
> +@@ -682,16 +682,7 @@ class BoostDependency(SystemDependency):
>           else:
>               tmp = []  # type: T.List[Path]
> --
> --            # Homebrew

Note: removed in https://github.com/mesonbuild/meson/commit/3c3fa0a12c68da8966410ad9bacd1148dc8bd65d
