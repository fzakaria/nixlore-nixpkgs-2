From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 01 Mar 2023 12:01:17 +0000
Message-ID: <217728.rc1121607591@nixpkgs.nixlore.dev>
In-Reply-To: <217728.rc1120996906@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.rc1120996906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1121607591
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

Yes but there's too much inconsistent logic in the `meson.build` files that will probably not install right with this (e.g. they could add more files and then those would have to be patched out too)

They're much less likely to add new config dirs that need to be changed at runtime than adding new files to install with inconsistent meson rules (and previously it was just these four that we manually patched with autotools too)

So idk if I'd call it more fragile than the patch, but admittedly a patch to fix their inconsistent logic is something potentially upstreamable
