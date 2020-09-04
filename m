From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Fri, 04 Sep 2020 15:57:39 +0000
Message-ID: <97051.rc483712036@nixpkgs.nixlore.dev>
In-Reply-To: <97051.patch.9a876638e33a@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev> <97051.patch.9a876638e33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#discussion_r483712036
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -19,7 +19,34 @@
> [...]
> +      [ linuxHeaders libcap curl.dev kmod xz pam acl
> +        libuuid glib libgcrypt libgpgerror libidn2
> +        pcre2 ] ++
> +        stdenv.lib.optional withKexectools kexectools ++
> +        stdenv.lib.optional withLibseccomp libseccomp ++
> +      [ libffi audit lz4 bzip2 libapparmor
> +        iptables gnu-efi
> +      ] ++ stdenv.lib.optional withSelinux libselinux;

Most of these probably are not dependencies of just libudev, are they?
