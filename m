From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: fix systemd unit files
Date: Sat, 24 Apr 2021 17:09:24 +0000
Message-ID: <120019.rc619684005@nixpkgs.nixlore.dev>
In-Reply-To: <120019.rc617168448@nixpkgs.nixlore.dev>
References: <120019@nixpkgs.nixlore.dev> <120019.rc617168448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120019#discussion_r619684005
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -195,6 +197,11 @@ rec {
>        ./man/md2man-all.sh -q
>  
>        installManPage man/*/*.[1-9]
> +    '' + ''
> +      # systemd
> +      mkdir -p $out/etc/systemd/system
> +      ln -s ${moby}/etc/systemd/system/docker.service $out/etc/systemd/system/docker.service
> +      ln -s ${moby}/etc/systemd/system/docker.socket $out/etc/systemd/system/docker.socket

Ok.  Moved under optionalString(stdenv.isLinux).
