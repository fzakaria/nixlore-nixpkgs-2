From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nut: update forgotten FOD, various cleanups
Date: Tue, 23 May 2023 11:01:17 +0000
Message-ID: <233031.rc1202080528@nixpkgs.nixlore.dev>
In-Reply-To: <233031.patch.a99c630c2762@nixpkgs.nixlore.dev>
References: <233031@nixpkgs.nixlore.dev> <233031.patch.a99c630c2762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233031#discussion_r1202080528
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
> @@ -8,42 +8,46 @@ stdenv.mkDerivation rec {
> [...]
> -      "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
> +      "--with-systemdsystemunitdir=$(out)/lib/systemd/system"
> +      "--with-systemdshutdowndir=$(out)/lib/systemd/system-shutdown"
> +      "--with-systemdtmpfilesdir=$(out)/lib/tmpfiles.d"
>        "--with-udev-dir=$(out)/etc/udev"
>      ];
>  
> +  # TODO: NUT installs systemd services, but these are largely useless, because they assume that configuration files

I would leave these services in there. However, to make them usable, one could substitute `$out/etc` with `/etc` in these services files, which would make them usable (at least in principle).
