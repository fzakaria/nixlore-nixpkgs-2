From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Fri, 03 Mar 2023 01:47:46 +0000
Message-ID: <217728.rc1123949132@nixpkgs.nixlore.dev>
In-Reply-To: <217728.rc1120996906@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.rc1120996906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1123949132
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,95 +1,93 @@
> [...]
> -    "--enable-drm"
> -    "--enable-gtk"
> -    "--enable-pango"
> -    "--enable-systemd-integration"
> -    "--enable-tracing"
> -    "--localstatedir=/var"
> +  mesonFlags = [
>      "--sysconfdir=/etc"

The more I look, there's really so many places where they are installed somewhere based on the variables that go into those compile definitions. Each plugin uses `plymouth_plugin_path` to install, themes are using `plymouth_themes_path` to install too, etc

I keep trying to minimize and find the least invasive changes (that would still make sense for upstream) on the meson files to get them to install stuff to the normal place but allow us to override the compile definitions that go in for looking at things at runtime, but I really can't find a way that would be reasonable to upstream

Perhaps we can just override CFLAGS to get our definitions later in the command arguments when compiling (so that way what those variables are will not matter) or maybe upstream would go for just adding options to set those four dirs just for the compile definitions?

I'm not sure what's best, as I'm really not that good with meson stuff and also don't know very well what I'm doing

Do you have any other ideas @jtojnar?
