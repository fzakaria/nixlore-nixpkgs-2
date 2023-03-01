From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 01 Mar 2023 12:39:07 +0000
Message-ID: <217728.rc1121656978@nixpkgs.nixlore.dev>
In-Reply-To: <217728.rc1120996906@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.rc1120996906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1121656978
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

> By fragile I meant that failures would not be revealed until runtime. By having to explicitly fix installation directories, we would know whenever a new file is added since the build would fail.

It already was silently failing at runtime as-is (took me a while to figure that out poking around in a minimal initrd environment...) but I do get your point and it is valid

> Do you have a list of problems you have found and tried to fix? It might be a good idea to record them as a Nixpkgs or upstream issue if we cannot resolve them now.

Yep! I should still have the wip fixes in my local plymouth clone so I'll grab those and make a list of the over-arching problems and post them here later

The biggest is that the meson files seem to assume that where it installs the files to will be the place it will find them at runtime, which is very untrue in our case and especially around plugins and stuff that it needs to look in `/etc` for but install to `$out/lib` iirc (so the real solution may in fact be just to make separate meson options for runtime paths it needs to compile in, or allow them to be overridden at runtime by env vars or something)
