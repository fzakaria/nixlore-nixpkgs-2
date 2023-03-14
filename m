From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Tue, 14 Mar 2023 19:30:52 +0000
Message-ID: <217728.rc1136088299@nixpkgs.nixlore.dev>
In-Reply-To: <217728.rc1120996906@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.rc1120996906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1136088299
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

@jtojnar So I played with it for a while and I did notice that Plymouth already has support for pulling everything but plugins from `runstatedir` already. I made a small patch to provide a meson option to enable loading plugins from there too, but had to make a good bit of changes to the module to get that to work correctly with loading those files to `/etc` (for a variety of reasons but basically we can only reliably put stuff like this there), but them making them available from `/run` (the configured `runstatedir`)

I also did the `DESTDIR` hack to deal with sysconfdir files

You can see WIP diff at https://github.com/lilyinstarlight/nixpkgs/compare/db2b1c5c1dedf3445237143dd0d2e007d6d68733~1...bfebb171273dc3a57be60990e63fb182643703eb that does work fully with multiple internal/external themes with the `boot.plymouth.logo` option on both systemd-initrd and stage-1-initrd (I have a local flake that makes a matrix of test cases for this now to test quickly)

Do you have thoughts on that approach before I commit any more time to it?
